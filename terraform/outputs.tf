output "instance_id" {
  value = aws_instance.app_host.id
}

output "public_ip" {
  value = aws_instance.app_host.public_ip
}
