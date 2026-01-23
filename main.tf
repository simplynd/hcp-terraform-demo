terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

# DEMO NARRATIVE:
# This bucket represents a "Production Asset."
# We will use this to demo:
# 1. State Locking (HCP manages the lock)
# 2. Drift (We will manually delete it later)
# 3. Policy (We will enforce tags on it later)

resource "aws_s3_bucket" "demo_bucket" {
  # We use a random suffix to ensure global uniqueness
  bucket_prefix = "hcp-demo-bucket-"
  
  # Force destroy allows us to clean up easily even if files are inside
  force_destroy = true

  tags = {
    Environment = "Dev"
    Department  = "Engineering"
    CostCenter = "1001"
  }
}

output "bucket_name" {
  value = aws_s3_bucket.demo_bucket.id
}