terraform {
  required_version = ">= 1.11.0, < 2.0.0"
  required_providers {
    tfe = {
      source = "hashicorp/tfe"
      version = "0.81.0"
    }
  }
  backend "s3" {}
}
provider "tfe" {
  hostname = var.tfe_hostname
}
