terraform {
  backend "s3" {
    bucket         = "hasroon-terraform-state-833090513377"
    key            = "aws-ai-infra/terraform.tfstate"
    region         = "ap-south-1"
    use_lockfile   = true
    encrypt        = true
  }
}