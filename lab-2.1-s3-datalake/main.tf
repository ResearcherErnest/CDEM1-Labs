module "s3_datalake" {
  source = "../modules/s3-datalake"

  aws_account_id = var.aws_account_id
  project_name   = var.project_name
  environment    = var.environment
  
  data_engineer_role_arn = var.data_engineer_role_arn
  glue_service_role_arn  = var.glue_service_role_arn
  redshift_role_arn      = var.redshift_role_arn
}
