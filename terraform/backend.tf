terraform {
  backend "s3" {
    bucket       = "your-tfstate-bucket"
    key          = "terraform.tfstate"
    region       = "ap-south-1"
    use_lockfile = true
    encrypt      = true
  }
}
