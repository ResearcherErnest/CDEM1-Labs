variable "project_name" {
  type    = string
  default = "aws-progressive-labs"
}

variable "aws_account_id" {
  type        = string
  description = "AWS Account ID"
}

variable "environment" {
  type    = string
  default = "lab"
}
