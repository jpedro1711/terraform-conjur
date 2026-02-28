terraform {
  required_providers {
    conjur = {
      source  = "cyberark/conjur"
    }
  }
}
  provider "conjur" {
    # Variables required for authentication to Conjur
    account = "conjur"
    appliance_url = "https://acme-lab-734.secretsmgr.cyberark.cloud/api"
    login = "host/data/terraform-apps/terraform-host"
    api_key = ""
  }

data "conjur_secret" "db_password" {
  name = "data/vault/app-app01/app01-db01/password"
}

data "conjur_secret" "db_address" {
  name = "data/vault/app-app01/app01-db01/address"
}

output "password-out" {
  value = "${data.conjur_secret.db_password.value}"
  sensitive = true
}

output "address-out" {
  value = "${data.conjur_secret.db_address.value}"
  sensitive = true
}

resource "local_file" "password-to-file" {
  content         = data.conjur_secret.db_password.value
  filename        = "${path.module}/password.txt"
  file_permission = "0664"
}

resource "local_file" "address-to-file" {
  content         = data.conjur_secret.db_address.value
  filename        = "${path.module}/address.txt"
  file_permission = "0664"
}