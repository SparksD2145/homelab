terraform {
  backend "s3" {
    bucket = "tf-state"
    key = "opnsense/terraform.tfstate"
    region = "us-east-1"

    skip_credentials_validation = true

    endpoints = {
      s3 = "https://sparks.codes/tf-state"
    }
  }

  required_providers {
    opnsense = {
      source  = "browningluke/opnsense"
      version = "0.26.0"
    }

    sops = {
      source  = "carlpett/sops"
      version = "1.4.1"
    }
  }
}

data "sops_file" "opnsense_secrets" {
  source_file = "secret.sops.yaml"
}

provider "opnsense" {
  uri        = data.sops_file.opnsense_secrets.data["opnsense_uri"]
  api_key    = data.sops_file.opnsense_secrets.data["opnsense_api_key"]
  api_secret = data.sops_file.opnsense_secrets.data["opnsense_api_secret"]
}
