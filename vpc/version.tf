terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws" 
      version = "6.28.0"
    }
  }
} 
terraform {
  backend "s3" {
    bucket = "mk-w7-terraformstatebucket"
    key    = "qa/terraform.tfstate"
    region = "us-east-1"
    use_lockfile = true
  }
}

provider "aws" { 
    region = "us-east-1" 
}