variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "aws_account_id" {
  type        = string
  description = "AWS Account ID"
}

variable "project_name" {
  type    = string
  default = "aws-progressive-labs"
}

variable "environment" {
  type    = string
  default = "lab"
}

variable "owner_name" {
  type        = string
  description = "Owner name used for default AWS resource tags"
  default     = "DataEngineer"
}

variable "data_engineer_role_arn" {
  type        = string
  description = "ARN of the Data Engineer IAM Role created in Lab 1.1"
}

variable "glue_service_role_arn" {
  type        = string
  description = "ARN of the Glue Service IAM Role created in Lab 1.1"
}

variable "redshift_role_arn" {
  type        = string
  description = "ARN of the Redshift IAM Role created in Lab 1.1"
}
