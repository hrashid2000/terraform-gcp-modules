resource "google_sql_database_instance" "instance" {
  name             = var.sql_instance_name
  region           = var.region
  database_version = var.database_version
  settings {
    tier    = var.db_type
    edition = "ENTERPRISE"
  }
  deletion_protection = false
}

resource "google_sql_database" "main_database" {
  for_each   = toset(var.db_name)
  name       = each.key
  instance   = google_sql_database_instance.instance.name
  depends_on = [google_sql_database_instance.instance, ]
}

resource "random_password" "password" {
  length           = 16
  special          = true
  override_special = "!#$%&*()-_=+[]{}<>:?"
}

resource "google_sql_user" "main_user" {
  name       = var.db_username
  instance   = google_sql_database_instance.instance.name
  password   = random_password.password.result
  depends_on = [google_sql_database_instance.instance, random_password.password, ]
}

resource "google_secret_manager_secret" "my_secret" {
  project   = var.project_id
  secret_id = var.secret_name

  replication {
    user_managed {
      replicas {
        location = var.region
      }
    }
  }
}

resource "google_secret_manager_secret_version" "my_secret_version" {
  secret      = google_secret_manager_secret.my_secret.id
  secret_data = random_password.password.result
  depends_on  = [google_secret_manager_secret.my_secret, random_password.password, ]
}