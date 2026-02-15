#--------------------------------------------------------------
# Random suffix for unique bucket name
#--------------------------------------------------------------
resource "random_id" "suffix" {
  byte_length = 4
}

#--------------------------------------------------------------
# S3 Bucket - Using STRING variables
#--------------------------------------------------------------
resource "aws_s3_bucket" "main" {
  # Using variables to build the name
  bucket = "${var.project_name}-${var.environment}-${random_id.suffix.hex}"

  tags = {
    Name        = "${var.project_name}-bucket"
    Environment = var.environment         # String variable
    Team        = var.extra_tags["Team"]  # Map variable - access by key
    Owner       = var.extra_tags["Owner"] # Map variable - access by key
  }
}

#--------------------------------------------------------------
# S3 Versioning - Using BOOL variable
#--------------------------------------------------------------
resource "aws_s3_bucket_versioning" "main" {
  bucket = aws_s3_bucket.main.id

  versioning_configuration {
    # If enable_versioning is true → "Enabled", else → "Disabled"
    status = var.enable_versioning ? "Enabled" : "Disabled"
  }
}

#--------------------------------------------------------------
# S3 Encryption
#--------------------------------------------------------------
resource "aws_s3_bucket_server_side_encryption_configuration" "main" {
  bucket = aws_s3_bucket.main.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

#--------------------------------------------------------------
# Block Public Access
#--------------------------------------------------------------
resource "aws_s3_bucket_public_access_block" "main" {
  bucket = aws_s3_bucket.main.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}