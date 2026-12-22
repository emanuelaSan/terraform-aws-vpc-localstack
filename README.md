# Terraform AWS VPC + S3 (LocalStack)

Terraform project that provisions a basic AWS network and a versioned S3 bucket,
tested locally with LocalStack (no AWS account required).

## What it creates

- 1 VPC ('10.0.0.0/16')
- 1 Internet Gateway
- 4 subnets across 2 Availability Zones
- 2 route tables (public with a default route to the IGW, private with local routing only)
- 1 S3 bucket with versioning enabled

| Subnet     | CIDR        | AZ           | Type    |
|------------|-------------|--------------|---------|
| public_a   | 10.0.1.0/24 | eu-south-1a  | Public  |
| public_b   | 10.0.2.0/24 | eu-south-1b  | Public  |
| private_a  | 10.0.3.0/24 | eu-south-1a  | Private |
| private_b  | 10.0.4.0/24 | eu-south-1b  | Private |

Public subnets route '0.0.0.0/0' through the Internet Gateway. Private subnets
have no route to the internet.

## Requirements

- [Terraform](https://developer.hashicorp.com/terraform/install) >= 1.16.5
- [Docker](https://docs.docker.com/get-docker/)
- [LocalStack](https://docs.localstack.cloud/) (running on port 4566)

## Usage

1. Start LocalStack:
   '''bash
   lstk start
   '''
2. Initialize the project and download the AWS provider:
   '''bash
   terraform init
   '''
3. Preview the changes:
   '''bash
   terraform plan
   '''
4. Create the resources:
   '''bash
   terraform apply
   '''
5. Remove everything when you are done:
   '''bash
   terraform destroy
   '''

## Notes

- The provider uses mock credentials and points to LocalStack ('http://127.0.0.1:4566').
  No real AWS resources are created and no costs are incurred.
- Region is 'eu-south-1'; the subnet Availability Zones must match it.

## Possible next steps

- Refactor into a reusable module with variables and outputs
- Add a NAT gateway and security groups
- Run on a real AWS account with remote state in S3