output "public_ip" {
  value = aws_instance.web.public_ip
}

output "public_dns" {
  value = aws_instance.web.public_dns
}

output "ssh_user" {
  value = "ec2-user"
}

output "ssh_key_path" {
  value = "${path.module}/id_rsa"
}
