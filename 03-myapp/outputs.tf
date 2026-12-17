output "urls" {
  value = [for i in range(var.replicas) : "http://localhost:${var.base_port + i}"]
}
