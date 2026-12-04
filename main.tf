terraform {
  required_version = ">= 1.9.0"

  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

provider "local" {}

resource "local_file" "lab_info" {
  filename = "${path.module}/lab-info.txt"

  content = <<-EOT
    AI381 Lab 4
    Terraform Local Infrastructure

    Owner: Yazan
    Course: AI381
    Lab: 4

    This file was created using Terraform.
  EOT
}