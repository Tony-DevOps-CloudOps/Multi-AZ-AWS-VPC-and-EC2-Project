# Multi-AZ AWS VPC and EC2 Infrastructure with Terraform

Infrastructure as Code project that provisions a network and compute environment on AWS across two Availability Zones in two regions, using Terraform and Terraform Cloud for remote state.

## Overview

The configuration builds two isolated VPCs, one per region, using a default AWS provider and an aliased provider (`aws.europe`). Each VPC has a public and a private subnet, an internet gateway, a route table and a security group. Four EC2 instances are deployed on top: a web server in each public subnet and an instance in each private subnet.

AMIs are never hardcoded. Terraform data sources look up the latest Amazon Linux 2 AMI in each region at plan time.

## Architecture

```text
                 Terraform Cloud (remote state & runs)

                 org: maya-diana / workspace: terraform_cloud

                                  |
          +-----------------------+------------------------+
          |                                                |
  Region 1 (default provider)                  Region 2 (provider alias: europe)

  VPC 10.0.0.0/16                              VPC 10.0.0.0/16

  AZ: var.az                                   AZ: var.az1
  |                                            |
  +-- Public subnet 10.0.1.0/24                +-- Public subnet 10.0.2.0/24
  |     EC2 t3.micro (web.sh)                  |     EC2 t3.small (web1.sh)
  |     Route table -> Internet Gateway        |     Route table -> Internet Gateway
  |                                            |
  +-- Private subnet 10.0.3.0/24               +-- Private subnet 10.0.4.0/24
        EC2 t3.micro                                 EC2 t3.small
```

## Resources Provisioned

| Resource | Region 1 | Region 2 (aws.europe) |
|---|---:|---:|
| VPC (10.0.0.0/16) | 1 | 1 |
| Public subnet (auto-assign public IP) | 1 | 1 |
| Private subnet | 1 | 1 |
| Internet gateway | 1 | 1 |
| Route table (default route to IGW) | 1 | 1 |
| Route table association (public subnet) | 1 | 1 |
| Security group | 1 | 1 |
| EC2 instance (public subnet, bootstrapped with user data) | 1 | 1 |
| EC2 instance (private subnet) | 1 | 1 |

Region 1 also defines security group ingress rules allowing SSH (22) and HTTP (80).

## Key Features

- Multi-region, multi-AZ deployment with provider aliases, so one configuration manages resources in two regions.
- Public and private subnet separation for network isolation. Public subnets assign public IPs; private subnets do not.
- Dynamic AMI selection with `aws_ami` data sources (`most_recent`, Amazon-owned, `amzn2-ami-*`, EBS, HVM, x86_64). No hardcoded AMI IDs.
- Bootstrapped web servers using `user_data` scripts (`web.sh`, `web1.sh`).
- Consistent tagging through provider `default_tags` plus per-resource names built from local values (for example `<name>-prod`, `<name>-dev`).
- Lifecycle management with `create_before_destroy`, `prevent_destroy` and `ignore_changes` on selected resources.
- Parameterised configuration with input variables for regions, AZs, CIDR blocks, instance types and key pairs.
- Pinned versions for the AWS provider (5.81.0) and Terraform.

## Technologies

Terraform, Terraform Cloud, AWS (VPC, EC2, Subnets, Internet Gateway, Route Tables, Security Groups), Amazon Linux 2, Bash.

## Prerequisites

- Terraform installed (version pinned in the terraform block)
- An AWS account with credentials that can create VPC and EC2 resources
- A Terraform Cloud account, organization and workspace matching the cloud block (or edit the block for your own)
- Existing EC2 key pairs in both regions
- `web.sh` and `web1.sh` user data scripts in the project directory

## Usage

### 1. Clone the repository

```bash
git clone https://github.com/Tony-DevOps-CloudOps/Multi-AZ-AWS-VPC-and-EC2-Project

cd Multi-AZ-AWS-VPC-and-EC2-Project
```


### 2. Initialise providers

```bash
terraform init
```

### 3. Review the execution plan

```bash
terraform plan
```

### 4. Apply the configuration

```bash
terraform apply
```

### 5. Destroy the resources when finished

```bash
terraform destroy
```

Variables without defaults must be supplied (for example in a `terraform.tfvars` file or as Terraform Cloud workspace variables): `region`, `region1`, `az`, `az1`, `key`, `key1`, plus the naming variables used by the locals.

## Outputs

| Output | Description |
|---|---|
| `ec2` | ARN of the Region 1 public EC2 instance |
| `ec21` | ID of the Region 1 public EC2 instance |
| `vpc` | ARN of the Region 1 VPC |
| `vpc1` | ID of the Region 1 VPC |
| `rt` | ID of the Region 1 route table |
| `ami` | ID of the AMI selected by the data source |

## What I Learned

- Managing multiple regions in one configuration with provider aliases
- Designing VPC networking: subnets, route tables, internet gateways, security groups
- Replacing hardcoded values with data sources and variables
- Controlling resource behaviour with lifecycle meta-arguments


## Author

**Ifeanyi Anthony Emereonyekwe, DevOps Engineer**
