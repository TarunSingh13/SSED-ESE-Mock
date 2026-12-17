terraform {
  required_version = ">= 1.9.0"

  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {
  host = "unix:///var/run/docker.sock"
}

resource "docker_network" "taskflow_network" {
  name   = "terraform-taskflow-network"
  driver = "bridge"
}

resource "docker_image" "frontend" {
  name         = var.frontend_image
  keep_locally = true
}

resource "docker_container" "frontend" {
  name  = "terraform-frontend"
  image = docker_image.frontend.image_id

  restart = "unless-stopped"

  ports {
    internal = 80
    external = var.frontend_port
    ip       = "127.0.0.1"
  }

  networks_advanced {
    name = docker_network.taskflow_network.name
  }

  networks_advanced {
    name = "ssed-ese-mock_app-net"
  }

  labels {
    label = "environment"
    value = "production"
  }

  labels {
    label = "managed-by"
    value = "terraform"
  }
}