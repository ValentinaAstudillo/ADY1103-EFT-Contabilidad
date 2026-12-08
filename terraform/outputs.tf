
output "instance_id" {
  value = aws_instance.observability.id
}

output "public_ip" {
  value = aws_instance.observability.public_ip
}

output "public_dns" {
  value = aws_instance.observability.public_dns
}

output "security_group_id" {
  value = aws_security_group.observability.id
}

output "grafana_url" {
  value = "http://${aws_instance.observability.public_ip}:3000"
}
