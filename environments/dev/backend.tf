terraform {
  backend "s3" {
    bucket       = "cloudcart-terraform-state-899505639863-eu-west-2"
    key          = "cloudcart/dev/terraform.tfstate"
    region       = "eu-west-2"
    use_lockfile = true
  }
}