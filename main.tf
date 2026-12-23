module "main_vpc" {
  source = "./modules/vpc"

  name = "main"
  azs = ["eu-south-1a", "eu-south-1b"]
  public_subnet_cidrs = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnet_cidrs = ["10.0.3.0/24", "10.0.4.0/24"]
}

resource "aws_s3_bucket" "data" {
  bucket = "bucket-dev-data"
  
}

resource "aws_s3_bucket_versioning" "version_data" {
  bucket = aws_s3_bucket.data.id

  versioning_configuration {
    status = "Enabled"
  }
  
}