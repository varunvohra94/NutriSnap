provider "google" {
  project = var.project_id
  region  = var.region
}
module "iam_dev" {
  source     = "../../modules/iam"
  project_id = var.project_id
  env        = "dev"

  # We will pass your local identity here to allow impersonation
  authorized_user_email = var.my_email
}

output "service_account_email" {
  value = module.iam_dev.agent_sa_email
}
