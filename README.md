
# project–deployandconfigureawebapp(terraform+ansible)

## Overview

This project demonstrates how to provision an EC2 instance using **Terraform** and configure a simple **Nginx web server** using **Ansible**.  
SSH key–based authentication is used, and all provisioning is automated to reflect **industry-standard practices**.

---

## Architecture

- **Terraform**:
  - Creates a `t2.micro` EC2 instance (Amazon Linux 2)
  - Generates a local SSH key and registers the public key as an AWS key pair
  - Creates a security group allowing:
    - HTTP (80) from anywhere
    - SSH (22) from a specific IP (the control)
  - Uses `data.aws_ami` to dynamically fetch the latest Amazon Linux 2 AMI
  - Tags all resources with standard tags (`Project`, `Owner`, `Environment`, `Name`)
- **Ansible**:
  - Installs and configures **Nginx**
  - Deploys a custom HTML page using a Jinja2 template
  - Enables and starts the Nginx service
  - Roles are used for modularity (`roles/nginx`)

---

## Prerequisites

- **Terraform v1.5+**
- **Ansible 2.14+**
- AWS account with credentials configured (via `aws configure` or environment variables)
- Linux/Mac or WSL on Windows
- Internet access to reach AWS and install packages

---

## Folder Structure

```

project–deployandconfigureawebapp(terraform+ansible)/
│
├── terraform/                  # Terraform configuration
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── provider.tf
│   ├── locals.tf
│   ├── data.tf
│   ├── backend.tf
│   └── modules/
│       ├── compute/
│       ├── keypair/
│       └── security/
│
├── ansible/                    # Ansible configuration
│   ├── inventory.ini           # Dynamic inventory can be generated
│   ├── site.yml                # Playbook
│   └── roles/
│       └── nginx/
│           ├── tasks/
│           │   └── main.yml
│           └── templates/
│               └── index.html.j2
│
├── id_rsa                      # Terraform-generated private key
├── APPLY.txt                   # Terraform apply log
├── DESTROY.txt                 # Terraform destroy log
└── README.md

````

---

## Usage

### 1. Provision Infrastructure

```bash
cd terraform
terraform init
terraform apply -auto-approve | tee ../APPLY.txt
````

This will:

* Create the EC2 instance
* Generate SSH key pair
* Create security groups
* Output the public IP of the EC2

**Output examples**:

```
public_ip = "x.x.x.x"
ssh_key_path = "./id_rsa"
ssh_user = "ec2-user"
```

---

### 2. Generate Inventory for Ansible

```bash
cd ../ansible
chmod +x update_inventory.sh 
./update_inventory
```

---

### 3. Configure EC2 with Ansible

```bash

ansible-playbook -i inventory.ini site.yml
```

This will:

* Install Nginx
* Deploy the web page template (`index.html.j2`)
* Enable and start the Nginx service

Verify by visiting: `http://<public_ip>` or running:

```bash
curl http://<public_ip>
```

---

### 4. Destroy Infrastructure

```bash
cd ../terraform
terraform destroy -auto-approve | tee ../DESTROY.txt
```

This will remove all resources provisioned by Terraform.

---

## Evidence

* **Webpage deployed**: Screenshot captured at `<public_ip>`
* **Terraform apply**: `APPLY.txt`
* **Terraform destroy**: `DESTROY.txt`
* **Ansible logs**: Playbook output shows Nginx installed and running
