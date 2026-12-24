# Infra EC2 Observability Lab

Automated AWS infrastructure provisioning, containerized observability stack, and CI validation pipeline built with **Terraform**, **Docker Compose**, and **GitHub Actions**.

## Architecture Overview
- **Cloud Provider:** AWS (`us-east-1`)
- **Compute:** EC2 `t3.micro` instance with automated Docker & Docker Compose installation via `user_data`
- **Security:** Hardened Security Group (`ec2-observability-lab-sg`) restricting SSH access to a single CIDR block (`/32`)
- **Observability Stack:** Prometheus + Grafana orchestrated with Docker Compose
- **CI Pipeline:** GitHub Actions running `terraform fmt -check`, `init -backend=false`, and `validate` on every push/PR to `main`

## Quick Start

### 1. Provision Infrastructure
```powershell
cd terraform
terraform init
terraform plan -var="allowed_ssh_cidr=<YOUR_IP>/32"
terraform apply -var="allowed_ssh_cidr=<YOUR_IP>/32"
```

## Verification Screenshots
<img width="1600" height="712" alt="docker-compose-ps png" src="https://github.com/user-attachments/assets/b9dfded3-01df-4557-9d21-4515da16c2d8" />
<img width="1600" height="675" alt="prometheus-targets png" src="https://github.com/user-attachments/assets/d7c3c43f-5122-48f2-8fbd-981cd890de97" />
<img width="1600" height="701" alt="grafana-login png" src="https://github.com/user-attachments/assets/79727fe0-6d1b-4570-92fc-04ada9b9b646" />




