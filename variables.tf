# ---------------------------------------------------------------------------
# Global Variables
# ---------------------------------------------------------------------------

variable "environment" {
  description = "Deployment environment (e.g., prod, uat)"
  type        = string
}

variable "aws_region" {
  description = "AWS region for all resources"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Project name prefix used for naming all resources"
  type        = string
  default     = "pavan-kumar"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "availability_zones" {
  description = "List of availability zones to deploy subnets into"
  type        = list(string)
  default     = ["ap-south-1a", "ap-south-1b"]
}

variable "bucket_date" {
  description = "Date suffix for S3 bucket naming (e.g., YYYY-MM-DD)"
  type        = string
}

variable "aws_account_id" {
  description = "AWS Account ID used to restrict S3 bucket policy"
  type        = string
}

variable "app_instance_type" {
  description = "EC2 instance type for compute instances"
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "AWS key pair name for SSH access to EC2 instances"
  type        = string
  default     = ""
}

variable "enable_bastion_public_ip" {
  description = "Whether to assign a public IP to the bastion host"
  type        = bool
  default     = true
}
