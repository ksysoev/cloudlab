terraform {
  # 1.8+ is required for moved blocks across resource types (see cloudflare.tf)
  required_version = ">= 1.8"

  required_providers {
    digitalocean = {
      source  = "digitalocean/digitalocean"
      version = "~> 2.0"
    }
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "~> 5.30"
    }

  }

  # Terraform Cloud backend configuration
  cloud {
    organization = "PetVerse"
    workspaces {
      name = "cloudlab-infrastructure"
    }
  }
}

provider "digitalocean" {
  token = var.do_token
}

provider "cloudflare" {
  api_token = var.cloudflare_api_token
}
