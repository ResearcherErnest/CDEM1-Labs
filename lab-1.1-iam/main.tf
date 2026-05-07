module "iam" {
  source = "../modules/iam"

  aws_account_id = var.aws_account_id
  project_name   = var.project_name
  environment    = var.environment
}
