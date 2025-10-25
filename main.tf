# variables.tf

variable "container_name" {
  description = "Name of the Docker container"
  type        = string
  default     = "my-nginx"
}

variable "external_port" {
  description = "External port for the container"
  type        = number
  default     = 8080
}

variable "image_name" {
  description = "Docker image to use"
  type        = string
  default     = "nginx:latest"
}


# main.tf

terraform {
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

resource "docker_image" "app" {
  name         = var.image_name
  keep_locally = false
}


resource "docker_container" "app" {
  name  = var.container_name
  image = docker_image.app.image_id

  ports {
    internal = 80
    external = var.external_port
  }
}


output "conatiner_url" {
  value = "http://localhost:${var.external_port}"
}


