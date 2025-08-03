provider "aws" {
    region = "us-east-1"
}

provider "vault" {
  address = "http://44.204.84.78:8200"
  skip_child_token = true

  auth_login {
    path = "auth/approle/login"

    parameters = {
      role_id = "b713fd6f-8500-3c50-feb7-85e258f8330d"
      secret_id = "5654abf5-5f20-8911-d70a-05f0efe59b74"
    }
  }
}
data "vault_kv_secret_v2" "example" {
  mount = "kv"
  name  = "test"
}