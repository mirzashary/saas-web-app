variable "aws_region" {
  type        = string
  description = "AWS region for deployment"
  default     = "ap-south-1"
}

variable "project_name" {
  type        = string
  description = "Project name used for resource naming"
  default     = "saas-prod"
}

variable "environment" {
  type        = string
  description = "Environment name"
  default     = "production"
}

variable "domain_name" {
  type        = string
  description = "Domain name for ALB HTTPS"
  default     = "example.com"
}

variable "alert_email" {
  type        = string
  description = "Email to receive budget + alarm alerts"
}

variable "instance_type" {
  type        = string
  default     = "t3.micro"
}

variable "key_pair_name" {
  type        = string
  description = "Optional EC2 key pair for debugging (recommended empty in prod)"
  default     = ""
}
