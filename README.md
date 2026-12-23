# Terraform AWS VPC module + S3 (LocalStack)

Terraform project that provisions a basic AWS network through a reusable VPC
module, plus a versioned S3 bucket. Everything runs locally with LocalStack,
so no AWS account is required.

## Project structure

```
.
├── main.tf            # calls the VPC module and creates the S3 bucket
├── providers.tf       # AWS provider pointing to LocalStack
├── outputs.tf         # root outputs
└── modules/
    └── vpc/
        ├── main.tf        # VPC, subnets, IGW, route tables
        ├── variables.tf   # module inputs
        └── outputs.tf     # module outputs
```

## What it creates

- 1 VPC (default `10.0.0.0/16`)
- 1 Internet Gateway
- Public and private subnets, spread across the given Availability Zones
- 2 route tables:
  - public: default route (`0.0.0.0/0`) to the Internet Gateway
  - private: local routing only
- Route table associations for every subnet
- 1 S3 bucket with versioning enabled

With the example values below, the VPC module creates 4 subnets:

| Subnet    | CIDR        | AZ          | Type    |
|-----------|-------------|-------------|---------|
| public_0  | 10.0.1.0/24 | eu-south-1a | Public  |
| public_1  | 10.0.2.0/24 | eu-south-1b | Public  |
| private_0 | 10.0.3.0/24 | eu-south-1a | Private |
| private_1 | 10.0.4.0/24 | eu-south-1b | Private |

## Module usage

```hcl
module "main_vpc" {
  source = "./modules/vpc"

  name                 = "main"
  azs                  = ["eu-south-1a", "eu-south-1b"]
  public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnet_cidrs = ["10.0.3.0/24", "10.0.4.0/24"]
}
```

### Module inputs

| Name                   | Type         | Default       | Description                                   |
|------------------------|--------------|---------------|-----------------------------------------------|
| `name`                 | string       | n/a           | Prefix used in resource names                 |
| `vpc_cidr`             | string       | `10.0.0.0/16` | CIDR block of the VPC                         |
| `azs`                  | list(string) | n/a           | Availability Zones, one per subnet            |
| `public_subnet_cidrs`  | list(string) | n/a           | CIDR blocks of the public subnets             |
| `private_subnet_cidrs` | list(string) | n/a           | CIDR blocks of the private subnets            |

### Module outputs

| Name                     | Description                    |
|--------------------------|--------------------------------|
| `vpc_id`                 | ID of the VPC                  |
| `public_subnet_ids`      | IDs of the public subnets      |
| `private_subnet_ids`     | IDs of the private subnets     |
| `public_route_table_id`  | ID of the public route table   |
| `private_route_table_id` | ID of the private route table  |

## Requirements

- [Terraform](https://developer.hashicorp.com/terraform/install) (tested with version 1.16.5)
- [Docker](https://docs.docker.com/get-docker/)
- [LocalStack](https://docs.localstack.cloud/) running on port 4566

## Usage

1. Start LocalStack:
 ```bash
   lstk start
   ```
2. Download the AWS provider and initialize the module:
   ```bash
   terraform init
   ```
3. Format and validate the code:
   ```bash
   terraform fmt
   terraform validate
   ```
4. Preview the changes:
   ```bash
   terraform plan
   ```
5. Create the resources:
   ```bash
   terraform apply
   ```
6. Inspect the outputs:
   ```bash
   terraform output
   ```
7. Remove everything when you are