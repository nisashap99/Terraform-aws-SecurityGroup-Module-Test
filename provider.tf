terraform {
  required_providers {
    aws ={
        source = "hashicorp/aws"
        version = "5.84.0"
    }
  }
    backend "s3" {
      bucket = "expense-project-env-dev"
      key = "Project-expense-dev-sg-test"
      region = "us-east-1"
      dynamodb_table = "expense-project-env-dev"
    }
}

provider "aws" {
    region = "us-east-1"
}