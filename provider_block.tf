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



