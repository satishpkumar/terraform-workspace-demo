output "workspace_name" {
  value = terraform.workspace
}

output "vpc_id" {
  value = aws_vpc.main.id
}
