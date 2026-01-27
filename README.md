# project–deployandconfigureawebapp (terraform + ansible)

## Overview

This project demonstrates how to provision an EC2 instance using **Terraform** and configure a modular **Nginx web server** using **Ansible**. It utilizes **Tag Inheritance** for precise, DRY (Don't Repeat Yourself) configuration management.

---

![Architecture Diagram](./pics/ansible-tf.png)

## Folder Structure

```text
project–deployandconfigureawebapp/
├── terraform/                  # Infrastructure as Code
│   └── ... (modules for compute, keypair, security)
├── ansible/
│   ├── inventory.ini
│   ├── site.yml                # Role assignment & Global Tags
│   ├── ansible.cfg
│   ├── update_inventory.sh
│   └── roles/
│       └── nginx/              # Modular Nginx Role
│           ├── tasks/
│           │   ├── main.yml    # Tag logic & task imports
│           │   ├── enable_nginx_repo.yml
│           │   ├── install_nginx.yml
│           │   ├── deploy_webpage.yml
│           │   └── start_nginx_service.yml
│           ├── templates/
│           │   └── index.html.j2
│           └── handlers/
│               └── main.yml
└── ...

```

---

## Ansible Tagging Logic

The project uses a hierarchical tagging system. You can run the entire playbook or target specific layers:

| Tag | Level | Action |
| --- | --- | --- |
| `nginx` | **Role** | Runs all tasks associated with Nginx. |
| `install` | **Import** | Runs repository setup and package installation. |
| `package` | **Specific** | Runs only the `yum install nginx` task. |
| `deploy` | **Specific** | Updates only the Jinja2 HTML template. |
| `service` | **Specific** | Ensures the Nginx service is started/enabled. |

---

## Usage

### 1. Provision Infrastructure

```bash
cd terraform
terraform init
terraform apply -auto-approve | tee ../APPLY.txt

```

### 2. Configure EC2 with Ansible

**Run Everything:**

```bash
cd ../ansible
ansible-playbook site.yml

```

**Run Strictly Specific Tasks:**
If you only want to install the package without running the full configuration:

```bash
ansible-playbook site.yml --tags "package"

```

If you only want to update the web content:

```bash
ansible-playbook site.yml --tags "deploy"

```

### 3. Verification

Verify by visiting `http://<public_ip>` or check the tags applied to your tasks:

```bash
ansible-playbook site.yml --list-tags

```

### 4. Destroy Infrastructure

```bash
cd ../terraform
terraform destroy -auto-approve | tee ../DESTROY.txt

```

---
