output "data_engineer_role_arn" {
  value = aws_iam_role.DataEngineerRole.arn
}

output "glue_service_role_arn" {
  value = aws_iam_role.GlueServiceRole.arn
}

output "glue_service_role_name" {
  value = aws_iam_role.GlueServiceRole.name
}

output "lambda_execution_role_arn" {
  value = aws_iam_role.LambdaExecutionRole.arn
}

output "redshift_role_arn" {
  value = aws_iam_role.RedshiftServiceRole.arn
}

output "analyst_readonly_role_arn" {
  value = aws_iam_role.AnalystReadOnlyRole.arn
}

output "datalake_bucket_access_policy_arn" {
  value = aws_iam_policy.datalake_bucket_access.arn
}
