variable "aws_region" {
  type    = string
  default = "us-east-1"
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

variable "aws_account_id" {
  type        = string
  description = "AWS Account ID. Declared so the shared root tfvars file can be used without warnings."
}

variable "enable_nat_gateway" {
  type        = bool
  description = "Enable NAT Gateway (costs $0.045/hr). Set to true only when required by the lab."
  default     = false
}
