output "container_names" {
  value = docker_container.web[*].name
}

output "urls" {
  value = [for i in range(var.replicas) : "http://localhost:${var.base_port + i}"]
}
