terraform {
  backend "s3" {
    bucket         = "pavan-kumar-tfstate-bucket"
    key            = "infrastructure/terraform.tfstate"
    region         = "ap-south-1"
    encrypt        = true
    dynamodb_table = "pavan-kumar-tfstate-lock"
  }
}
