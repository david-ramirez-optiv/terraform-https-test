/*
terraform {
  required_version = ">= 1.0.0"
}

output "message" {
  value       = "Hello from Terraform"
}
*/

terraform {
  required_version = ">= 1.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "us-east-2"
}

data "aws_caller_identity" "current" {}

output "account_id" {
  value = data.aws_caller_identity.current.account_id
}

output "user_arn" {
  value = data.aws_caller_identity.current.arn
}

resource "aws_s3_bucket" "test" {
  bucket = "dramirez-tf-test-bucket-20260727"
}

output "bucket_name" {
  value = aws_s3_bucket.test.bucket
}