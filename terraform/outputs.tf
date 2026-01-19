output "public_ip" {
  value = module.compute.public_ip
}

output "ssh_user" {
  value = "ec2-user"
}

output "ssh_key_path" {
  value = module.keypair.private_key_path
}
output "instance_id" {
  value = module.compute.instance_id
  description = "The EC2 instance ID"
}

output "private_ip" {
  value = module.compute.private_ip
}
output "region" {
  value = var.aws_region
}
output "instance_type" {
  value = module.compute.instance_type
}