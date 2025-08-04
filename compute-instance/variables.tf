
variable "vm_name" {
  type = string
}

variable "machine_type" {
  type = string
  default = "e2-small"
}

variable "zone" {
  type    = string
  default = "us-east1-c"
}

variable "image" {
  type = string
  default = "debian-cloud/debian-12"
}

variable "disk_size" {
  type    = number
  default = 20
}

variable "subnetwork" {
  type = string
}