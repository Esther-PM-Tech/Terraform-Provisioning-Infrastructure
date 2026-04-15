terraform {
  backend "s3" {
    bucket = "esther-s3-backup-bucket-15-04-2026" 
    key    = "milestone2/terraform.tfstate"
    region = "us-east-1"
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "storage_bucket" {
  bucket = "esther-s3-backup-bucket-15-04-2026"

  tags = {
    Name  = "app-backup-bucket"
    Owner = "Esther"
  }
}

resource "aws_s3_bucket_versioning" "storage_versioning" {
  bucket = aws_s3_bucket.storage_bucket.id
  versioning_configuration {
    status = "Enabled"
  }
}