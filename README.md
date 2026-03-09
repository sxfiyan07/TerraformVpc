# 🚀 AWS Multi-Tier Infrastructure with Terraform

A production-grade AWS infrastructure built using **Terraform (IaC)**, implementing a secure multi-tier architecture with public/private subnets, Bastion Host, Application Load Balancer, and automated web server deployment.

---

## 📐 Architecture Overview

```
                        Internet
                           │
                    ┌──────▼──────┐
                    │     ALB     │  (Application Load Balancer)
                    └──────┬──────┘
                           │
              ┌────────────▼────────────┐
              │        Public Subnet     │
              │  ┌──────────────────┐   │
              │  │  Bastion Host    │   │
              │  └────────┬─────────┘   │
              └───────────┼─────────────┘
                          │ SSH
              ┌───────────▼─────────────┐
              │        Private Subnet    │
              │  ┌──────────────────┐   │
              │  │   Web Server     │   │
              │  │   (Apache2)      │   │
              │  └──────────────────┘   │
              └─────────────────────────┘
                          │
                    ┌─────▼──────┐
                    │ NAT Gateway │
                    └─────┬──────┘
                          │
                       Internet
```

---

## 🏗️ Infrastructure Components

| Resource | Details |
|---|---|
| **VPC** | Custom VPC with CIDR `172.16.0.0/16`, DNS hostnames enabled |
| **Subnets** | 2 Public + 2 Private subnets across 2 Availability Zones |
| **Internet Gateway** | Allows public subnet internet access |
| **NAT Gateway** | Allows private subnet outbound internet access |
| **Elastic IP** | Static public IP attached to NAT Gateway |
| **Route Tables** | Separate public and private route tables |
| **Bastion Host** | EC2 in public subnet for secure SSH access |
| **Web Server** | EC2 in private subnet running Apache2 |
| **ALB** | Application Load Balancer with health checks |
| **Target Group** | Routes ALB traffic to web server on port 80 |
| **Security Groups** | Granular inbound/outbound rules per resource |

---

## 🔒 Security Groups

### Bastion Host SG
| Type | Port | Source |
|---|---|---|
| Inbound | 22 (SSH) | Your IP only |
| Outbound | All | `0.0.0.0/0` |

### Webserver SG
| Type | Port | Source |
|---|---|---|
| Inbound | 22 (SSH) | Bastion Host SG |
| Inbound | 80 (HTTP) | ALB SG |
| Outbound | All | `0.0.0.0/0` |

### ALB SG
| Type | Port | Source |
|---|---|---|
| Inbound | All | `0.0.0.0/0` + `::/0` |
| Outbound | All | `0.0.0.0/0` + `::/0` |

---

## 📁 Project Structure

```
terraform-aws/
├── provider.tf         # AWS provider and Terraform version
├── vars.tf             # Input variables
├── vpc.tf              # VPC, subnets, IGW, NAT, route tables
├── security_group.tf   # All security groups and rules
├── keypair.tf          # EC2 key pairs
├── instance.tf         # EC2 instances (Bastion + Webserver)
├── alb.tf              # ALB, listener, target group
├── userdata.sh         # Apache2 setup and template deployment
├── .gitignore          # Excludes sensitive files
└── README.md           # Project documentation
```

---

## 🚀 Getting Started

### Prerequisites
- [Terraform](https://www.terraform.io/downloads) >= 1.3.0
- AWS CLI configured with credentials
- SSH key pairs generated

### Generate SSH Key Pairs
```bash
ssh-keygen -t rsa -b 4096 -f dove    # for Bastion Host
ssh-keygen -t rsa -b 4096 -f web     # for Web Server
```

### Deploy
```bash
# Initialize Terraform
terraform init

# Preview changes
terraform plan

# Apply infrastructure
terraform apply
```

### SSH Access
```bash
# SSH into Bastion Host
ssh -i dove.pem ubuntu@<bastion-public-ip>

# Copy web key to Bastion
scp -i dove.pem web.pem ubuntu@<bastion-public-ip>:~/.ssh/

# From Bastion, SSH into Web Server
ssh -i ~/.ssh/web.pem ubuntu@<webserver-private-ip>
```

### Access Website
```
http://<ALB-DNS-Name>
```

---

## 🧹 Cleanup
```bash
terraform destroy
```

---

## 🛡️ Security Best Practices Applied

- ✅ Private key files excluded from git via `.gitignore`
- ✅ Web server placed in **private subnet** — not directly accessible from internet
- ✅ Bastion Host is the **only SSH entry point**
- ✅ ALB SG → Webserver SG using **SG references** (not CIDR)
- ✅ NAT Gateway for **outbound-only** internet access from private subnet
- ✅ EBS volumes **encrypted** at rest

---

## 👨‍💻 Author

> Built with ❤️ using Terraform & AWS
