module "networking" {

  source = "./modules/networking"

  aws_region = var.aws_region

  vpc_cidr = var.vpc_cidr

  public_subnet_1 = var.public_subnet_1
  public_subnet_2 = var.public_subnet_2

  private_subnet_1 = var.private_subnet_1
  private_subnet_2 = var.private_subnet_2
}
module "s3" {
  source = "./modules/s3"

  bucket_name = var.bucket_name
}
module "ecs" {
  source = "./modules/ecs"

  aws_region = var.aws_region
  account_id = var.account_id

  subnet_ids        = module.networking.public_subnet_ids
  security_group_id = module.networking.ecs_security_group_id

  target_group_arn = module.networking.target_group_arn

  db_host     = module.rds.db_endpoint
  db_port     = "5432"
  db_name     = var.db_name
  db_user     = var.db_user
  db_password = var.db_password
}
module "rds" {

  source = "./modules/rds"

  vpc_id = module.networking.vpc_id

  private_subnet_ids = module.networking.private_subnet_ids

  security_group_id = module.networking.rds_security_group_id

}