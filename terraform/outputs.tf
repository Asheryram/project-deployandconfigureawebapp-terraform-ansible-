output "public_ip" {
  value = module.compute.public_ip
}

output "ssh_user" {
  value = "ec2-user"
}

output "ssh_key_path" {
  value = module.keypair.private_key_path
}
