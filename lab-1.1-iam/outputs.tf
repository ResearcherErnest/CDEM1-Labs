output "data_engineer_role_arn" {
  value = module.iam.data_engineer_role_arn
}

output "glue_service_role_arn" {
  value = module.iam.glue_service_role_arn
}

output "lambda_execution_role_arn" {
  value = module.iam.lambda_execution_role_arn
}

output "redshift_role_arn" {
  value = module.iam.redshift_role_arn
}

output "analyst_readonly_role_arn" {
  value = module.iam.analyst_readonly_role_arn
}
