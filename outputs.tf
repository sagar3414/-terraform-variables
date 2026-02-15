#--------------------------------------------------------------
# Simple Outputs
#--------------------------------------------------------------
output "bucket_name" {
  description = "Name of the S3 bucket"
  value       = aws_s3_bucket.main.id
}

output "bucket_arn" {
  description = "ARN of the S3 bucket"
  value       = aws_s3_bucket.main.arn
}

#--------------------------------------------------------------
# Show the variables we used
#--------------------------------------------------------------
output "project_name" {
  description = "Project name used"
  value       = var.project_name
}

output "environment" {
  description = "Environment used"
  value       = var.environment
}

output "versioning_enabled" {
  description = "Is versioning enabled"
  value       = var.enable_versioning
}

#--------------------------------------------------------------
# Show LIST variable
#--------------------------------------------------------------
output "allowed_users" {
  description = "List of allowed users"
  value       = var.allowed_users
}

output "first_user" {
  description = "First user in the list"
  value       = var.allowed_users[0]
}

#--------------------------------------------------------------
# Show MAP variable
#--------------------------------------------------------------
output "extra_tags" {
  description = "Extra tags map"
  value       = var.extra_tags
}

output "team_name" {
  description = "Team name from tags"
  value       = var.extra_tags["Team"]
}