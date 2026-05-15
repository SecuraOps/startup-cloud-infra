provider "scaleway" {
  access_key      = var.access_key
  secret_key      = var.secret_key
  organization_id = var.organization_id
  project_id      = var.project_id
  zone            = var.scaleway_zone
  region          = var.scaleway_region
}

data "scaleway_account_project" "default" {
  name = var.project_name
}

resource "scaleway_container_namespace" "development" {
  name = "einv-serverless-dev-ns"
}

resource "scaleway_container" "frontend" {
  name           = "einv-frontend-dev-container"
  description    = "NGINX container deployed with terraform"
  namespace_id   = scaleway_container_namespace.development.id
  tags           = ["frontend", "serverless"]
  image = "${var.git_provider}/${var.github_owner}/${var.github_repo_frontend}:${var.image_tag}"
  port           = 80

  cpu_limit = 1120
  memory_limit_bytes = 2048000000
  min_scale = 0
  max_scale = 2

  privacy = "public"
  protocol = "http1"

  environment_variables = {
    "REACT_APP_BACKEND_URL" = scaleway_container.backend.public_endpoint
  }

}

resource "scaleway_container" "backend" {
  name           = "einv-backend-dev-container"
  description    = "Fastapi container deployed with terraform"
  namespace_id   = scaleway_container_namespace.development.id
  tags           = ["backend", "serverless"]
  image = "${var.git_provider}/${var.github_owner}/${var.github_repo_backend}:${var.image_tag}"
  port           = 8000

  cpu_limit = 1120
  memory_limit_bytes = 2048000000
  min_scale = 0
  max_scale = 2

  privacy = "public"
  protocol = "http1"

  environment_variables = {
    "APP_ENV" = "development"
  }

  secret_environment_variables = {
    "AUTH_PROVIDER"               = var.auth_provider
    "AUTH_ALLOW_LEGACY_FALLBACK"  = var.auth_allow_legacy_fallback
    "DATABASE_BACKEND"            = var.database_backend
    "SUPABASE_URL"                = var.supabase_url
    "SUPABASE_ANON_KEY"           = var.supabase_anon_key
    "SUPABASE_POOLER_URL"         = var.supabase_pooler_url
    "EXCHANGE_RATE_API_KEY"       = var.exchange_rate_api_key
    "EXCHANGE_RATE_API_URL"       = var.exchange_rate_api_url
    "EXCHANGE_RATE_API_PATH"      = var.exchange_rate_api_path
    "STRIPE_SECRET_KEY"           = var.stripe_secret_key
    "STRIPE_WEBHOOK_SECRET"       = var.stripe_webhook_secret
    "STRIPE_PRICE_ID_STARTER"     = var.stripe_price_id_starter
    "STRIPE_PRICE_ID_PRO"         = var.stripe_price_id_pro
    "STRIPE_PRICE_ID_ENTERPRISE"  = var.stripe_price_id_enterprice
    "STORECOVE_BASE_URL"          = var.storecove_base_url
    "STORECOVE_API_KEY"           = var.storecove_api_key
    "STORECOVE_LEGAL_ENTITY_ID"   = var.storecove_legal_entity_id
    "STORECOVE_WEBHOOK_SECRET"    = var.storecove_webhook_secret
    "STORECOVE_SIMULATOR_ENABLED" = var.storecove_simulator_enabled
    "PEPPOL_NETWORK_PROVIDER"     = var.peppol_network_provider
    "ARCHIVE_ENABLED"             = var.archive_enabled
    "ARCHIVE_REGION"              = var.archive_region
    "ARCHIVE_RETENTION_YEARS"     = var.archive_retention_years
  }
}