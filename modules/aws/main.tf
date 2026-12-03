variable "environment" { type = string }
variable "vpc_cidr" { type = string }
variable "bucket_name" { type = string }

resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name        = "kafka-${var.environment}-vpc"
    Environment = var.environment
  }
}

resource "aws_subnet" "main" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = cidrsubnet(var.vpc_cidr, 8, 1)
  map_public_ip_on_launch = false

  tags = {
    Name        = "kafka-${var.environment}-subnet"
    Environment = var.environment
  }
}

resource "aws_s3_bucket" "storage" {
  bucket = var.bucket_name

  tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

resource "aws_s3_bucket_versioning" "storage" {
  bucket = aws_s3_bucket.storage.id
  versioning_configuration {
    status = "Enabled"
  }
}

output "vpc_id" { value = aws_vpc.main.id }
output "bucket_name" { value = aws_s3_bucket.storage.id }
