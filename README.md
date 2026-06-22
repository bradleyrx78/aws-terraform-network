#Automated Multi-tier AWS Network Infra

Notes : As for now, the repositories contain only network setups and will be updated to become more complex including web apps deployment.

📌 Project overview

This project establishes a production-ready, secure and scalable virtual network topology on AWS using IAC with Terraform. It automates the provisioning of core networking components that can be used to support high-availability web apps and containerized workloads.

🏗️ Architecture

- VPC
- Public Subnet
- Internet Gateway
- Custom route tables

💰 Cost optimization and ephemeral infrastrucure

This setups can be used as cost optimization best practices, since it was designed as en "ephemeral environment". By utilizing the Terraform's tech, the entire Infra can be used during active hours and destoyed at night to eliminate idle cloud cost usage.

🛠️ Tech stack
- Cloud provider: AWS
- IAC : Terraform
- Version Control : Github
- Networking : VPC, Subnets, Internet gateways and routing tables.

🚀 Deployment Lifecycle

### Prerequisites
1. Install the [Terraform CLI](https://hashicorp.com).
2. Configure your AWS credentials using a secure IAM profile:
   ```bash
   aws configure --profile cloud-adminbrr
   ```

### Execution Commands
```bash
# Initialize workspace and download provider plugins
terraform init

# Execute a dry-run preview to validate resource changes
terraform plan

# Deploy infrastructure live
terraform apply --auto-approve

# Completely teardown the stack to eliminate idle charges
terraform destroy --auto-approve
```
