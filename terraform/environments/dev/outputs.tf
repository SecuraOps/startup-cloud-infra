output "front_endpoint" {
  value = scaleway_container.frontend.public_endpoint
}

output "front_domain_name" {
  value = scaleway_container.frontend.domain_name
}

output "backend_endpoint" {
  value = scaleway_container.frontend.public_endpoint
}

output "backend_domain_name" {
  value = scaleway_container.frontend.domain_name
}