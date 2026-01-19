#!/bin/bash

# Get the public IP from Terraform
PUBLIC_IP=$(terraform output -raw public_ip)

# Create inventory.ini
cat > inventory.ini <<EOL
[web]
$PUBLIC_IP ansible_user=ec2-user ansible_ssh_private_key_file=./id_rsa
EOL

echo "Inventory generated with IP: $PUBLIC_IP"
