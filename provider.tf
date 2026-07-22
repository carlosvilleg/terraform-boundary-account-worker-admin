terraform {
  required_providers {
    boundary = {
      source  = "hashicorp/boundary"
      version = "1.6.0"
    }
  }
}

provider "boundary" {
	addr = var.BOUNDARY_ADDR
	token = var.BOUNDARY_TOKEN
}

