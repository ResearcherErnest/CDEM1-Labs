output "data_lake_bucket_id" {
  value = module.s3_datalake.bucket_name
}

output "data_lake_bucket_arn" {
  value = module.s3_datalake.bucket_arn
}

output "data_lake_logs_bucket_id" {
  value = module.s3_datalake.logs_bucket_name
}
