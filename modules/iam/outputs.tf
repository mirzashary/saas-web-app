variable "project_name" { type = string }
variable "environment" { type = string }

output "instance_profile_name" {
  value = aws_iam_instance_profile.ec2_profile.name
}
