provider "aws" {
  region = var.region
  # credenciais via AWS_PROFILE/env vars
}

# Exemplo multi-região com alias
provider "aws" {
  alias  = "usw2"
  region = "us-west-2"
}

#https://github.com/observeinc/terraform-provider-observe/blob/9db35dc973e22f78b82a78cfafed27735a0a099a/docs/index.md?plain=1#L73
provider "observe" {
  customer = var.observe_customer
  api_token  = var.observe_api_token
  domain = "observeinc.com"
}
