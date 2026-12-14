terraform {
  backend "s3" {
    bucket       = "heh-tfstate-dev-ousma"
    key          = "network/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}