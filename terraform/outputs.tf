output "app_url" {
  description = "TaskFlow application URL"
  value       = "http://127.0.0.1:${var.frontend_port}"
}

output "container_name" {
  description = "Frontend container name"
  value       = docker_container.frontend.name
}

output "network_name" {
  description = "Terraform-managed Docker network"
  value       = docker_network.taskflow_network.name
}

output "container_id" {
  description = "Frontend container ID"
  value       = docker_container.frontend.id
}