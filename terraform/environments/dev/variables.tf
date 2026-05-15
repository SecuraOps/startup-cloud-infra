variable "project_name" {
  type = string
}

variable "access_key" {
  type = string
  sensitive = true
}

variable "secret_key" {
  type = string
  sensitive = true
}

variable "organization_id" {
  type = string
  sensitive = true
}

variable "project_id" {
  type = string
  sensitive = true
}

variable "scaleway_zone" {
  type = string
  sensitive = true
}

variable "scaleway_region" {
  type = string
  sensitive = true
}

variable "github_owner" {
  type = string
}

variable "github_repo_frontend" {
  type = string
}

variable "github_repo_backend" {
  type = string
}

variable "image_tag" {
  type = string
}

variable "auth_provider" {
  type = string
}

variable "auth_allow_legacy_fallback" {
  type = bool
  default = false
}

variable "database_backend" {
  type = string
}

variable "supabase_url" {
  type = string
}

variable "supabase_anon_key" {
  type = string
}

variable "supabase_pooler_url" {
  type = string
}

variable "exchange_rate_api_key" {
  type = string
}

variable "exchange_rate_api_url" {
  type = string
}

variable "exchange_rate_api_path" {
  type = string
}

variable "stripe_secret_key" {
  type = string
}

variable "stripe_webhook_secret" {
  type = string
}

variable "stripe_price_id_starter" {
  type = string
}

variable "stripe_price_id_pro" {
  type = string
}

variable "stripe_price_id_enterprice" {
  type = string
}

variable "storecove_base_url" {
  type = string
}

variable "storecove_api_key" {
  type = string
}

variable "storecove_legal_entity_id" {
  type = string
}

variable "storecove_webhook_secret" {
  type = string
}

variable "storecove_simulator_enabled" {
  type = bool
  default = false
}

variable "peppol_network_provider" {
  type = string
}

variable "archive_enabled" {
  type = bool
}

variable "archive_region" {
  type = string
}

variable "archive_retention_years" {
  type = number
  default = 10
}

variable "git_provider" {
  type = string
}