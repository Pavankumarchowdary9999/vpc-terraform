# ---------------------------------------------------------------------------
# Networking Outputs
# ---------------------------------------------------------------------------
output "vpc_id" {
  description = "ID of the created VPC"
  value       = module.networking.vpc_id
}

output "public_subnet_ids" {
  description = "List of public subnet IDs"
  value       = module.networking.public_subnet_ids
}

output "private_subnet_ids" {
  description = "List of private subnet IDs"
  value       = module.networking.private_subnet_ids
}

output "db_subnet_ids" {
  description = "List of DB subnet IDs"
  value       = module.networking.db_subnet_ids
}

# ---------------------------------------------------------------------------
# Compute Outputs
# ---------------------------------------------------------------------------
output "bastion_public_ip" {
  description = "Public IP address of the bastion host"
  value       = module.compute.bastion_public_ip
}

output "bastion_instance_id" {
  description = "Instance ID of the bastion host"
  value       = module.compute.bastion_instance_id
}

output "app_instance_id" {
  description = "Instance ID of the app server"
  value       = module.compute.app_instance_id
}

output "app_private_ip" {
  description = "Private IP address of the app server"
  value       = module.compute.app_private_ip
}

# ---------------------------------------------------------------------------
# Storage Outputs
# ---------------------------------------------------------------------------
output "s3_bucket_id" {
  description = "ID of the created S3 bucket"
  value       = module.storage.bucket_id
}

output "s3_bucket_arn" {
  description = "ARN of the created S3 bucket"
  value       = module.storage.bucket_arn
}

output "s3_bucket_regional_domain_name" {
  description = "Regional domain name of the S3 bucket"
  value       = module.storage.bucket_regional_domain_name
}
