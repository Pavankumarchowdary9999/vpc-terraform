# ---------------------------------------------------------------------------
# Networking Module
# ---------------------------------------------------------------------------
module "networking" {
  source = "./modules/networking"

  vpc_cidr           = var.vpc_cidr
  environment        = var.environment
  project_name       = var.project_name
  availability_zones = var.availability_zones
}

# ---------------------------------------------------------------------------
# Compute Module
# ---------------------------------------------------------------------------
module "compute" {
  source = "./modules/compute"

  environment              = var.environment
  project_name             = var.project_name
  vpc_id                   = module.networking.vpc_id
  public_subnet_id         = module.networking.public_subnet_ids[0]
  private_subnet_id        = module.networking.private_subnet_ids[0]
  instance_type            = var.app_instance_type
  key_name                 = var.key_name
  enable_bastion_public_ip = var.enable_bastion_public_ip
}

# ---------------------------------------------------------------------------
# Storage Module
# ---------------------------------------------------------------------------
module "storage" {
  source = "./modules/storage"

  bucket_name    = "${var.project_name}-${var.environment}-bucket-${var.bucket_date}"
  environment    = var.environment
  project_name   = var.project_name
  aws_account_id = var.aws_account_id
}
