terraform {
  backend "azurerm" {
    resource_group_name = "ptd-pulse"
    storage_account_name = "prdsaterraform"
    container_name = "terraformstate"
    key = "terraform-qfe-tfstate"
    sas_token = "sv=2024-11-04&ss=bfqt&srt=sco&sp=rwdlacupiytfx&se=2025-10-24T23:05:55Z&st=2025-10-24T14:50:55Z&spr=https&sig=8sZLvAOmG2HaR1LDewSoZvRWamPokwdAP4rvP3HASMM%3D"
  }
}

module "prd" {
  source = "../terramodules"
    environment = "qfe"
    myadd = "8"
}
