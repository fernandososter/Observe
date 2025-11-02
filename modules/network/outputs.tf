###################################
# modules/network/outputs.tf
###################################

output "vpc_id" {
  value = aws_vpc.main.id
}

output "subnet_id" {
  value = aws_subnet.public.id
}

output "security_group_id" {
  value = aws_security_group.default_sg.id
}

output "public_subnet_cidr" {
  value = aws_subnet.public.cidr_block
}
