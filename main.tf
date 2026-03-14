terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

resource "docker_image" "nginx" {
  name = "nginx:latest"
}

resource "docker_container" "web" {
  image = docker_image.nginx.image_id
  name  = "nginx_container"

  ports {
    internal = 80
    external = 9090
  }
}

resource "docker_image" "redis" {
  name = "redis:latest"
}

#nginx server

output "nginx_url" {
  value = "http://localhost:9090"
}

output "redis_port" {
  value = "6379"
}
