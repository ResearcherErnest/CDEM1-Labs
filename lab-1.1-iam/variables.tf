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
