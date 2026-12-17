/*terraform {
  backend "s3" {
    bucket = "cybergee-terraform-state"
    key    = "terraform/state"
    region = "us-east-1"
  }
}*/



terraform {
  backend "s3" {
    bucket  = "cybergee-terraform-state"
    key     = "terraform/terraform.tfstate"
    region  = "us-east-1"
    encrypt = true
    #use_lockfile = true
  }
}
