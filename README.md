# Terraform and Ansible AWS Lab

A practice project where I used Terraform to create AWS infrastructure and Ansible to configure the servers.

## What is in it

- `terraform/` - VPC with public and private subnets, internet gateway, NAT gateway, route tables, security groups, IAM role and instance profile, a bastion EC2 instance in the public subnet, and an app EC2 instance in the private subnet. State is kept in S3. It also stores two Jenkins values in SSM Parameter Store as a learning exercise.
- `ansible/` - playbook that configures both servers: creates a devops user with passwordless sudo, turns off root and password SSH login, sets up the UFW firewall and fail2ban, installs Docker, and installs Nginx with a simple hello page on the app server.

## Tools

AWS, Terraform, Ansible, Docker, Nginx, UFW, fail2ban.

## How to run

1. Set your own bucket name in `terraform/backend.tf`, and check the region, AMI, and key pair name in `terraform/main.tf`.
2. Create the infrastructure:

   ```
   cd terraform
   terraform init
   terraform apply
   ```

   The outputs give the bastion public IP and the app private IP.

3. Put those IPs in `ansible/hosts.ini` in place of the placeholders. The app server is in a private subnet, so connect to it through the bastion, for example with an SSH ProxyJump setting.
4. Install the Ansible collection and run the playbook:

   ```
   cd ansible
   ansible-galaxy collection install -r requirements.yml
   ansible-playbook -i hosts.ini site.yml
   ```

## What I practiced

Writing Terraform for a VPC with public and private subnets, using a bastion host to reach a private server, keeping Terraform state in S3, and using Ansible for basic server hardening and setup.
