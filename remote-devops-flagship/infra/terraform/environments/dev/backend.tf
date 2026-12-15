terraform {
  backend "s3" {
    bucket       = "waseem-remote-devops-tfstate--ap-southeast-2"
    key          = "remote-devops-flagship/dev/terraform.tfstate"
    region       = "ap-southeast-2"
    encrypt      = true
    use_lockfile = true
  }
}