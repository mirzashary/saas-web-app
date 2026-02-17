module "vpc" {
  source       = "./modules/vpc"
  project_name = var.project_name
  environment  = var.environment
}

module "security_groups" {
  source       = "./modules/security-group"
  project_name = var.project_name
  environment  = var.environment
  vpc_id       = module.vpc.vpc_id
}

module "iam" {
  source       = "./modules/iam"
  project_name = var.project_name
  environment  = var.environment
}

module "alb" {
  source              = "./modules/alb"
  project_name        = var.project_name
  environment         = var.environment
  vpc_id              = module.vpc.vpc_id
  public_subnet_ids   = module.vpc.public_subnet_ids
  alb_security_group  = module.security_groups.alb_sg_id
}

module "asg" {
  source                 = "./modules/ec2-asg"
  project_name           = var.project_name
  environment            = var.environment
  private_subnet_ids     = module.vpc.private_subnet_ids
  ec2_security_group     = module.security_groups.ec2_sg_id
  instance_profile_name  = module.iam.instance_profile_name
  target_group_arn       = module.alb.target_group_arn
  instance_type          = var.instance_type
  key_pair_name          = var.key_pair_name
}

module "monitoring" {
  source        = "./modules/monitoring"
  project_name  = var.project_name
  environment   = var.environment
  asg_name      = module.asg.asg_name
  alb_arn       = module.alb.alb_arn
  alert_email   = var.alert_email
}

module "budget" {
  source      = "./modules/budget"
  budget_name = "${var.project_name}-${var.environment}-monthly-budget"
  alert_email = var.alert_email
}
