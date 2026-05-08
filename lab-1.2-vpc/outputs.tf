output "vpc_id" {
  value = module.vpc.vpc_id
}

output "public_subnet_id" {
  value = module.vpc.public_subnet_ids["1a"]
}

output "private_subnet_1a_id" {
  value = module.vpc.private_subnet_ids["1a"]
}

output "private_subnet_1b_id" {
  value = module.vpc.private_subnet_ids["1b"]
}

output "public_nat_sg_id" {
  value = module.security_groups.public_nat_sg_id
}

output "private_compute_sg_id" {
  value = module.security_groups.private_compute_sg_id
}

output "private_db_sg_id" {
  value = module.security_groups.private_db_sg_id
}
