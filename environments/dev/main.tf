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
module "storage" {
  source = "../../modules/storage"

  project_name   = var.project_name
  environment    = var.environment
  aws_account_id = data.aws_caller_identity.current.account_id
  aws_region     = data.aws_region.current.region
}
module "database" {
  source = "../../modules/database"

  project_name = var.project_name
  environment  = var.environment

  private_subnet_ids         = module.networking.private_db_subnet_ids
  database_security_group_id = module.security.database_security_group_id
}
module "monitoring" {
  source = "../../modules/monitoring"

  project_name = var.project_name
  environment  = var.environment

  ec2_instance_id = module.compute.instance_id
  db_instance_id  = module.database.db_instance_id
}