provider "aws" {
  region = local.region
  assume_role {
    role_arn     = "arn:aws:iam::${local.accounts[local.profile]}:role/terraform"
    session_name = "terraform_session"
  }
}
