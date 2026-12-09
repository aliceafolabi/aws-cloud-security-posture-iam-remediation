provider "aws" {
  region = "us-east-1"

  default_tags {
    tags = {
      Project = "iam-remediation-lab"
      Managed = "terraform"
    }
  }
}