terraform {
  backend "s3" {
    bucket         = "saas-prod-terraform-state-file"
    key            = "saas-prod/terraform.tfstate"
    region         = "ap-south-1"
    use_lockfile = true
    encrypt        = true
  }
}
