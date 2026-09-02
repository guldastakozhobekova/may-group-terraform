terraform {
  backend "s3" {
    bucket = "guldasta-terraform-backend"
    key    = "statefile/virginia/terraform.tfstate" #file name on s3 if you dont have this file path terrafrom automatically creates it
    region = "us-east-2"
    use_lockfile = true
  }
}
