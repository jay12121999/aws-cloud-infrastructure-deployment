data "aws_caller_identity" "current" {}

data "aws_region" "current" {}

data "aws_availability_zones" "available" {
  state = "available"
}

module "networking" {
  source = "../../modules/networking"

  project_name = var.project_name
  environment  = var.environment

  availability_zones = slice(
    data.aws_availability_zones.available.names,
    0,
    2
  )
}
module "security" {
  source = "../../modules/security"

  project_name = var.project_name
  environment  = var.environment
  vpc_id       = module.networking.vpc_id

  admin_cidr = "0.0.0.0/0"
}
module "iam" {
  source = "../../modules/iam"

  project_name = var.project_name
  environment  = var.environment
}
module "compute" {
  source = "../../modules/compute"

  project_name = var.project_name
  environment  = var.environment

  subnet_id                 = module.networking.public_subnet_id
  security_group_id         = module.security.web_security_group_id
  iam_instance_profile_name = module.iam.ec2_instance_profile_name
}