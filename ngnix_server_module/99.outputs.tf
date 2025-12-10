#output the public IP of the instance
output "server_public_ip" {
  description = "Direccion IP publica del servidor EC2"
  value = aws_instance.nginx-server.public_ip
}

output "server_public_dns" {
  description = "DNS publico del servidor EC2"
  value = aws_instance.nginx-server.public_dns
}