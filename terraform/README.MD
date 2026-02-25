Scalable 3-Tier AWS Architecture with Terraform (DevSecOps Project)
📌 Project Overview

This project demonstrates the deployment of a highly available, scalable, and secure 3-tier architecture on AWS using Terraform (Infrastructure as Code).

The system follows modern DevSecOps best practices, including:

Modular Terraform structure

Zero-Trust network segmentation

Auto Scaling Groups

Network Load Balancers

Multi-AZ RDS deployment

Golden AMI strategy

Secure bastion access

The architecture is production-style and fully automated via Terraform.

🏗 Architecture Overview
Internet
   ↓
Public Network Load Balancer
   ↓
Nginx (Frontend - Auto Scaling Group)
   ↓
Private Network Load Balancer
   ↓
Tomcat (Backend - Auto Scaling Group)
   ↓
Amazon RDS MySQL (Multi-AZ)

Additional components:

Bastion Host (secure SSH access)

VPC with public & private subnets

Internet Gateway & NAT Gateway

Strict Security Group controls

🛠 Technologies Used

AWS (EC2, VPC, NLB, ASG, RDS, IAM, S3)

Terraform (Modular IaC)

Nginx (Frontend reverse proxy)

Apache Tomcat (Backend app server)

MySQL (RDS)

Amazon Linux 2

Bastion Host (administrative access)

🔐 Security & DevSecOps Enhancements

This project implements modern security standards:

✅ Zero-Trust Networking

Database tier restricted to backend SG only

Backend tier restricted to frontend SG only

No public access to private layers

✅ Principle of Least Privilege

IAM policies scoped to minimal required actions

No wildcard permissions

✅ Private Database

RDS deployed in private subnets

publicly_accessible = false

✅ Health Checks & Resilience

NLB TCP health checks

ASG with ELB health monitoring

Multi-AZ RDS deployment

✅ Immutable Infrastructure

Golden AMIs used for consistent instance builds

No manual configuration drift

📂 Terraform Project Structure
.
├── main.tf
├── variables.tf
├── outputs.tf
├── terraform.tfvars
├── modules/
│   ├── networking/
│   ├── security/
│   ├── bastion/
│   ├── frontend/
│   ├── backend/
│   └── rds/

Each module is reusable and independently manageable.

⚙️ Deployment Steps
1️⃣ Clone Repository
git clone <repo-url>
cd <project-folder>
2️⃣ Initialize Terraform
terraform init
3️⃣ Validate Configuration
terraform validate
4️⃣ Review Execution Plan
terraform plan
5️⃣ Deploy Infrastructure
terraform apply
🌐 Accessing the Application

After deployment:

Terraform outputs:

public_nlb_dns = nginx-nlb-xxxx.elb.amazonaws.com

Open in browser:

http://<public_nlb_dns>
🧠 Key Learning Outcomes

This project demonstrates:

Building full 3-tier cloud architecture from scratch

Debugging Load Balancer target group issues

Creating and using Golden AMIs properly

Understanding health check behavior

Designing secure subnet segmentation

Managing Auto Scaling Groups

Avoiding configuration drift

Layer-by-layer infrastructure troubleshooting

🛑 Common Troubleshooting Scenarios
Issue	Root Cause	Fix
Target Group Unhealthy	Service not installed in AMI	Rebuild Golden AMI
Load Balancer Timeout	Missing listener	Add aws_lb_listener
Mixed nginx pages	Multiple ASG instances	Use Launch Template user_data
Cannot SSH	Missing key pair	Attach key_name in Terraform
📈 Business Value

This architecture provides:

High Availability

Fault Tolerance

Secure Segmentation

Repeatable Infrastructure

Production-Ready Scalability

Cloud-Native Design

Future Improvements

Add HTTPS with ACM + SSL

Integrate AWS WAF

Add CI/CD pipeline (GitHub Actions / Jenkins)

Containerize with ECS/EKS

Replace Bastion with SSM Session Manager

Centralized logging (CloudWatch / ELK)

Add monitoring & alerting dashboards

👨🏽‍💻 Author

Olalekan Okunleye
Cloud / DevOps / Infrastructure Engineer