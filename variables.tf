#--------------------------------------------------------------
# STRING Variables
#--------------------------------------------------------------
variable "aws_region" {
  description = "AWS region to deploy"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Name of the project"
  type        = string
  default     = "my-project"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

#--------------------------------------------------------------
# BOOL Variable
#--------------------------------------------------------------
variable "enable_versioning" {
  description = "Enable S3 bucket versioning"
  type        = bool
  default     = true
}

#--------------------------------------------------------------
# LIST Variable
#--------------------------------------------------------------
variable "allowed_users" {
  description = "List of team members"
  type        = list(string)
  default     = ["sagar", "john", "mary"]
}

#--------------------------------------------------------------
# MAP Variable
#--------------------------------------------------------------
variable "extra_tags" {
  description = "Additional tags"
  type        = map(string)
  default = {
    Team  = "Platform"
    Owner = "Sagar"
  }
}