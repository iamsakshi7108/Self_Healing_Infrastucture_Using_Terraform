#  Self-Healing EC2 Architecture using Terraform

## Project Overview
This project demonstrates a **self-healing cloud infrastructure** on AWS using **Terraform**.  
The architecture automatically detects failed EC2 instances and replaces them without manual intervention by integrating an **Application Load Balancer (ALB)** and an **Auto Scaling Group (ASG)**.


## What is Self-Healing Infrastructure?
Self-healing infrastructure is a system that can automatically:
- Detect unhealthy resources
- Terminate failed EC2 instances
- Launch new instances automatically
- Maintain desired capacity and availability

This project achieves self-healing using **Auto Scaling health checks and Load Balancer integration**.

## Architecture Diagram

![](./Pictures/self_healing.drawio.png)

## How the System Works

1. User sends an HTTP request to the ALB DNS endpoint
2. ALB forwards the request to a healthy EC2 instance
3. Auto Scaling Group continuously monitors instance health
4. If an EC2 instance becomes unhealthy:
   - It is automatically terminated
   - A new EC2 instance is launched
5. ALB routes traffic only to healthy instances
 
## Step-1: Terraform Files
  Write the following terraform files
  1. main.tf
  2. variable.tf


## Step-2:Deploy Infrastructure
      terraform apply --auto-approve

![](./Pictures/1.png)

![](./Pictures/2.png)

## Resources Created After terraform apply

### 1. Networking Resources

- VPC – Isolated virtual network

- Public Subnets (2 or more) – Deployed across multiple Availability Zones

- Internet Gateway – Enables internet access for public resources

- Route Table – Routes outbound traffic to the Internet Gateway

### 2. Load Balancing Resources

- Application Load Balancer (ALB)

  - Internet-facing

  - Deployed across multiple Availability Zones

![](./Pictures/Screenshot%202025-12-16%20230455.png)

- Target Group

   - Registers EC2 instances

    - Performs health checks on instances

![](./Pictures/Screenshot%202025-12-16%20230506.png)

- ALB Listener

    - Listens on HTTP port 80

   - Forwards traffic to the target group

![](./Pictures/Screenshot%202025-12-16%20230558.png)

### 3. Auto Scaling Resources

- Launch Template

   - Defines EC2 instance configuration

    - Includes AMI, instance type, key pair, and user-data script

- Auto Scaling Group (ASG)

    - Maintains desired number of EC2 instances

    - Automatically replaces unhealthy instances

    - Integrated with the ALB target group

![](./Pictures/Screenshot%202025-12-16%20230519.png)

### 4.Compute Resources

- EC2 Instances

    - Launched and managed by the Auto Scaling Group

    - Automatically created, terminated, and replaced

    - Runs a web server (Apache via user-data)

## Self-Healing Test (Verification)

1. Go to AWS Console → EC2

2. Manually terminate one EC2 instance

![](./Pictures/Screenshot%202025-12-16%20230849.png)

3. Observe:

- Auto Scaling Group launches a new instance

![](./Pictures/Screenshot%202025-12-16%20231023.png)

- Application remains accessible via ALB

**This confirms self-healing behavior.**

## Conclusion

This project showcases a production-style self-healing architecture where failures are automatically handled using AWS services and Terraform. It highlights best practices for building resilient, scalable, and highly available cloud infrastructure.

**If you find this project useful, consider giving the repository a star!**