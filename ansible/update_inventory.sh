#!/bin/bash
set -euo pipefail

# Move to Terraform directory
cd ../terraform

# Read Terraform outputs
PUBLIC_IP=$(terraform output -raw public_ip)
INSTANCE_ID=$(terraform output -raw instance_id || echo "N/A")
INSTANCE_TYPE=$(terraform output -raw instance_type || echo "t2.micro")
PRIVATE_IP=$(terraform output -raw private_ip || echo "N/A")
REGION=$(terraform output -raw region || echo "eu-central-1")

# Move back to Ansible directory
cd ../ansible

# Create inventory
cat > inventory.ini <<EOL
[web]
$PUBLIC_IP ansible_user=ec2-user ansible_ssh_private_key_file=../terraform/id_rsa \
instance_id=$INSTANCE_ID instance_type=$INSTANCE_TYPE private_ip=$PRIVATE_IP region=$REGION
EOL

chmod 600 ../terraform/id_rsa
echo "Inventory generated with IP: $PUBLIC_IP"
