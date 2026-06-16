output "bastion_instance_id" {
  description = "Bastion host instance ID"
  value       = aws_instance.bastion.id
}

output "bastion_public_ip" {
  description = "Bastion host public IP"
  value       = aws_instance.bastion.public_ip
}

output "bastion_security_group_id" {
  description = "Bastion security group ID"
  value       = aws_security_group.bastion.id
}

output "app_instance_id" {
  description = "App server instance ID"
  value       = aws_instance.app.id
}

output "app_private_ip" {
  description = "App server private IP"
  value       = aws_instance.app.private_ip
}

output "app_security_group_id" {
  description = "App server security group ID"
  value       = aws_security_group.app.id
}

output "ssm_instance_profile_name" {
  description = "SSM IAM instance profile name"
  value       = aws_iam_instance_profile.ssm.name
}
