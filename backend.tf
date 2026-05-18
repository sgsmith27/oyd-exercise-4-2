terraform {
  backend "s3" {
    bucket         = "sgsmith27-orders-tfstate"
    key            = "orders/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "sgsmith27-orders-locks"
    encrypt        = true
  }
}