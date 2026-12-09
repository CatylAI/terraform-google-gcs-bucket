# The smallest correct call: every secure default applies. A consumer sources the module by tag:
#   source  = "CatylAI/gcs-bucket/google"
#   version = "0.3.0"
module "bucket" {
  source = "../.."

  context = {
    tenant      = "acme"
    environment = "uat"
    component   = "orders"
    repo        = "orders-service"
  }
  name       = "uploads"
  project_id = "acme-uat"
  location   = "US-EAST1"
}
