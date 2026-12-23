\# Infra EC2 Observability Lab



Automated AWS infrastructure provisioning, containerized observability stack, and CI validation pipeline built with \*\*Terraform\*\*, \*\*Docker Compose\*\*, and \*\*GitHub Actions\*\*.



\## Architecture Overview

\- \*\*Cloud Provider:\*\* AWS (`us-east-1`)

\- \*\*Compute:\*\* EC2 `t3.micro` instance with automated Docker \& Docker Compose installation via `user\_data`

\- \*\*Security:\*\* Hardened Security Group (`ec2-observability-lab-sg`) restricting SSH access to a single CIDR block (`/32`)

\- \*\*Observability Stack:\*\* Prometheus + Grafana orchestrated with Docker Compose

\- \*\*CI Pipeline:\*\* GitHub Actions running `terraform fmt -check`, `init -backend=false`, and `validate` on every push/PR to `main`



\## Quick Start



\### 1. Provision Infrastructure

```powershell

cd terraform

terraform init

terraform plan -var="allowed\_ssh\_cidr=<YOUR\_IP>/32"

terraform apply -var="allowed\_ssh\_cidr=<YOUR\_IP>/32"

