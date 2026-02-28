output "public_ip" {
  description = "Dirección IP pública de la instancia EC2"
  value       = aws_instance.web_server.public_ip
}

output "web_url" {
  description = "URL del servidor web"
  value       = "http://${aws_instance.web_server.public_ip}"
}
