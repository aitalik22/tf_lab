terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

resource "docker_image" "myapp" {
  name = "myapp:tf"

  build {
    context = "${path.module}/app"
  }
}

resource "docker_container" "app" {
  count  = var.replicas
  name   = "tf-myapp-${count.index + 1}"
  image  = docker_image.myapp.image_id
  memory = var.memory_mb

  ports {
    internal = 8000
    external = var.base_port + count.index
  }
}
