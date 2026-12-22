terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~>5.0"
    }
  }
}



provider "aws" {
  region                      = "us-east-1"
  access_key                  = "mock_access_key"
  secret_key                  = "mock_secret_key"
  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true

  # Per le versioni recenti, basta indirizzare l'endpoint generale
  endpoints {
    apigateway = "http://127.0.0.1:4566"
    dynamodb   = "http://127.0.0.1:4566"
    iam        = "http://127.0.0.1:4566"
    lambda     = "http://127.0.0.1:4566"
    s3         = "http://127.0.0.1:4566"
    sns        = "http://127.0.0.1:4566"
    sqs        = "http://127.0.0.1:4566"
    ec2        = "http://127.0.0.1:4566"
  }
}

