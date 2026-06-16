variable "bucket_name" {
  description = "Full name of the S3 bucket"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "project_name" {
  description = "Project name prefix"
  type        = string
}

variable "aws_account_id" {
  description = "AWS Account ID for bucket policy restriction"
  type        = string
}
