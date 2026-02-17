variable "project_name" { type = string }
variable "environment" { type = string }

variable "private_subnet_ids" { type = list(string) }
variable "ec2_security_group" { type = string }

variable "instance_profile_name" { type = string }
variable "target_group_arn" { type = string }

variable "instance_type" { type = string }
variable "key_pair_name" { type = string }
