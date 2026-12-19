provider "aws" {
  region = var.region

  default_tags {
    tags = {
      Environment = "Development"
      Service     = "VPC"
      ManagedBy   = "Teflon"
    }
  }
}

provider "aws" {
  alias  = "europe"
  region = var.region1
}

terraform {
  required_version = "1.17.1"

  cloud {

    organization = "maya-diana"

    workspaces {
      name = "terraform_cloud"
    }
  }
}



