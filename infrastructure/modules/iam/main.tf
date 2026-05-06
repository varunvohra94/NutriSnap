locals {
  agent_roles = [
    "roles/aiplatform.user",        # Use Vertex AI/Gemini
    "roles/storage.admin",          # Manage GCS buckets & TF state
    "roles/run.admin",              # Deploy Cloud Run services
    "roles/datastore.user",         # Access Firestore/Database
    "roles/iam.serviceAccountUser", # Required to deploy Cloud Run as an SA
    "roles/compute.networkAdmin",   # To setup Load Balancers/VPCs if needed
    "roles/logging.logWriter"       # Allow the app to write logs
  ]
}

resource "google_project_iam_member" "agent_granular_roles" {
  for_each = toset(local.agent_roles)
  project  = var.project_id
  role     = each.value
  member   = "serviceAccount:${google_service_account.agent_sa.email}"
}

resource "google_service_account" "agent_sa" {
  account_id   = "nutrisnap-agent-executor-${var.env}"
  display_name = "NutriSnap Agent Executor (${var.env})"
}

# Allow your specific user email to "act as" this service account
resource "google_service_account_iam_member" "user_impersonation" {
  service_account_id = google_service_account.agent_sa.name
  role               = "roles/iam.serviceAccountTokenCreator"
  member             = "user:${var.authorized_user_email}"
}

