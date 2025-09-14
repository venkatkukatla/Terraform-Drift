terraform {
  backend "s3" {
    bucket         = "my-terraform-backendjguughguf"
    key            = "global/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-state-locks"
    encrypt        = true
  }
}

