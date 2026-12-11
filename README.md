# Three-Tier AWS Project

This project uses Terraform to build the network foundation for a three-tier application on AWS. It is a learning project that shows how the web, application, and database layers can be kept in separate network areas.

![Three-tier AWS architecture](architecture.svg)

## How the architecture works

The project runs in the AWS us-east-1 region inside a VPC with the address range 10.0.0.0/16. The VPC is divided across two Availability Zones so that key parts of the design can run in separate data centers.

### 1. A visitor reaches the load balancer

A visitor sends an HTTP request over the internet. The request enters the VPC through the Internet Gateway and reaches the public Application Load Balancer. The load balancer can send requests to web servers in either Availability Zone.

### 2. The web tier receives the request

The web tier uses Ubuntu EC2 instances in public subnets. An Auto Scaling group keeps at least two instances running and can add more when needed. The web security group accepts HTTP traffic from the load balancer.

The instances still need a web server or website installed before they can return a useful page.

### 3. The application tier is planned

The design has private application subnets in both Availability Zones. The application security group is set to accept traffic on port 8080 from the web tier.

The application EC2 instances and application code have not been added yet. The dashed boxes in the diagram show this planned part of the architecture.

### 4. The database stays private

The database is an encrypted PostgreSQL RDS instance in private database subnets. It is configured for Multi-AZ operation. Its security group allows PostgreSQL traffic on port 5432 from the application tier.

The database is not directly accessible from the internet.

## Network layout

The VPC uses six /24 subnets:

- Public web subnets: 10.0.0.0/24 and 10.0.1.0/24
- Private application subnets: 10.0.2.0/24 and 10.0.3.0/24
- Private database subnets: 10.0.4.0/24 and 10.0.5.0/24

The Internet Gateway gives public subnets internet access. A NAT Gateway lets resources in private subnets make outbound connections, such as downloading updates, without accepting direct inbound internet connections. This project currently uses one NAT Gateway.

Security groups act as traffic rules between the layers: the load balancer can reach web servers, web servers can reach the application port, and the application tier can reach PostgreSQL.

## What is implemented

Terraform currently defines the VPC, subnets, route tables, Internet Gateway, NAT Gateway, security groups, public load balancer, web Auto Scaling group, and private Multi-AZ database.

The application subnets and security group are ready for the next stage, but application compute and software still need to be built. HTTPS, a domain name, and automatic web server installation are not configured yet.

## GitHub deployment workflow

The workflow in .github/workflows/terraform.yml checks formatting and Terraform configuration on pull requests. A manual GitHub Actions run can create a plan, apply it, or destroy the Terraform-managed infrastructure.

Before using the workflow, connect the project to a GitHub repository, configure an AWS IAM role for GitHub OpenID Connect, and create an S3 bucket for Terraform state. The existing local Terraform state must be migrated to that bucket before the first GitHub deployment. This keeps GitHub Actions working from the same resource records as your local project.
