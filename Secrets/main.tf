provider "aws" {
    region = "us-east-1"
}

provider "vault" {
  address = "http://44.204.84.78:8200"
  skip_child_token = true

  auth_login {
    path = "auth/approle/login"

    parameters = {
      role_id = "Put of your role_id here"
      secret_id = "Put of your secret_id here"
    }
  }
}
data "vault_kv_secret_v2" "example" {
  mount = "kv"
  name  = "test"
}