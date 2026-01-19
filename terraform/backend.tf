terraform {
  backend "s3" {
    bucket         = "tf-state-asher-yram"
    key            = "webapp/terraform.tfstate"
    region         = "eu-central-1"
    use_lockfile = true
    encrypt        = true
  }
}
