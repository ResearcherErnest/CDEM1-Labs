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

variable "enable_nat_gateway" {
  type        = bool
  description = "Enable NAT Gateway (costs $0.045/hr). Set to true only when required by the lab."
  default     = false
}
