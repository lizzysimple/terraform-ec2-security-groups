output "frontend_tag" {
  value = aws_instance.frontend.tags["Name"]
}

output "backend_tag" {
  value = aws_instance.backend.tags["Name"]
}

output "database_tag" {
  value = aws_instance.database.tags["Name"]
}

output "frontend_id" {
  value = aws_instance.frontend.id
}

output "backend_id" {
  value = aws_instance.backend.id
}

output "database_id" {
  value = aws_instance.database.id
}

output "frontend_sg_id" {
  value = aws_security_group.frontend_sg.id
}

output "backend_sg_id" {
  value = aws_security_group.backend_sg.id
}

output "database_sg_id" {
  value = aws_security_group.database_sg.id
}