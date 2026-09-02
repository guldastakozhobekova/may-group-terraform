terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
  region = var.region
}
# variabbles in terraform 
variable "region" {
  default = "us-east-2"
  type = string 
  description = "provide region"
}       