terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.50.0"
    }
  }

  backend "s3" {
    bucket         = "akhilesh-123987-bkt"
    key            = "envs/gha-preprod/terraform.tfstate"
    region         = "us-west-1"
    encrypt        = true
    dynamodb_table = "tfstate-lock-akhilesh"
  }
}
