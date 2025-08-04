provider "google" {
  project = var.project_id
  region  = var.region
}

data "google_compute_network" "existing_vpc" {
  name    = var.vpc_name
  project = var.project_id
}

data "google_compute_subnetwork" "existing_subnet" {
  project = var.project_id
  region  = var.region
  name    = var.subnet_name
}