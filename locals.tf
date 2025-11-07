locals {
  app_name    = "serverless-app"
  environment = var.environment
  region      = var.region

  tags = {
    Project     = local.app_name
    Environment = local.environment
    ManagedBy   = "Terraform"
  }
}