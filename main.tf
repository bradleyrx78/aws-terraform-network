terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region  = "ap-southeast-1" #region singapore
  profile = "cloud-adminbrr" #aws cli profile
}

#vpc from modules
module "vpc" {
  source          = "./modules/vpc"
  vpc_cidr        = "10.0.0.0/16"
  vpc_name        = "brr-vpc"
  vpc_public_cidr = "10.0.1.0/24"
  az              = "ap-southeast-1a"
}


