provider "aws" {
  region = var.region
}

terraform{
  backend "s3"{
    bucket  = "bcmstate-demo17"
    key     = "terraform.tfstate"
    region  = "us-east-1"
  }
}

module "networkings" {
  source = "./modules/networking"
}