terraform {
  backend "gcs" {
    bucket = "nutrisnap-tfstate-varun-hobby-project-dev"
    prefix = "terraform/state/dev"
  }
}
