## 📌 Project Overview
This repository contains a full-stack, highly available AWS infrastructure provisioned via **Terraform**. As a Junior Cloud Engineer at TechCorp, I have designed this architecture to ensure high availability across multiple availability zones, secure network isolation for private resources, and centralized administrative access via a Bastion Host.

### Key Architecture Features:
* **High Availability:** Infrastructure deployed across two Availability Zones (AZs).
* **Network Isolation:** Public subnets for the Load Balancer and Bastion; Private subnets for Web and Database servers.
* **Scalable Web Layer:** Apache web servers running on ARM64 Amazon Linux 2 instances behind an Application Load Balancer.
* **Database Layer:** A secured PostgreSQL 11 instance accessible only from the web tier or administrative bastion.

---

## 🛠 Prerequisites
Before deployment, ensure you have the following:
1.  **Terraform v1.x+** installed on your local machine.
2.  **AWS CLI** configured with valid IAM credentials.
3.  An existing **AWS EC2 Key Pair** (e.g., `exam.pem`) in your AWS account.
4.  Standard Linux terminal tools (`curl`, `ssh`).

---

## 🚀 Deployment Steps

1.  **Clone the Repository:**
    ```bash
    git clone [https://github.com/](https://github.com/)[YOUR_GITHUB_USERNAME]/month-one-assessment.git
    cd month-one-assessment
    ```

2.  **Initialize the Directory:**
    Downloads the necessary AWS providers.
    ```bash
    terraform init
    ```

3.  **Generate a Plan:**
    Replace `your-key-name` with your actual AWS SSH key name.
    ```bash
    terraform plan \
      -var="my_ip=$(curl -s [http://checkip.amazonaws.com](http://checkip.amazonaws.com))/32" \
      -var="key_name=your-key-name" \
      -out=plan.out
    ```

4.  **Execute Deployment:**
    ```bash
    terraform apply "plan.out"
    ```

---

## 🔐 Administrative Access & Verification

### 1. Web Access (Load Balancer)
Access the application by pasting the `alb_dns_name` output into your browser:
`http://techcorp-alb-1813235114.us-east-1.elb.amazonaws.com`

### 2. Secure SSH Access (Bastion Jump)
To access private instances, use the SSH ProxyJump method to tunnel through the Bastion:
```bash
# Connect to Web Server
ssh -i [key].pem -J ec2-user@[BASTION_IP] ec2-user@[WEB_PRIVATE_IP]

# Connect to Database Server
ssh -i [key].pem -J ec2-user@[BASTION_IP] ec2-user@[DB_PRIVATE_IP]
```
### 3. Database Verification
Once logged into the DB server, verify the Postgres instance:

Bash

sudo -u postgres psql
# Type \q to exit the prompt
🧹 Cleanup Instructions
To avoid unnecessary AWS costs (specifically for the NAT Gateways and ALB), destroy the resources immediately after verification:

Bash

terraform destroy \
  -var="my_ip=$(curl -s [http://checkip.amazonaws.com](http://checkip.amazonaws.com))/32" \
  -var="key_name=your-key-name"

Author: Junaid Ajibola

Submission Date: April 2026
