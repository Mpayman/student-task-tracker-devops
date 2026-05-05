terraform {
  required_version = ">= 1.5.0"

  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

resource "local_file" "deployment_notes" {
  filename = "${path.module}/generated/deployment-notes.txt"

  content = <<EOT
Application name: ${var.app_name}
Application type: Static HTML/CSS/JS website
Container image: ${var.docker_image}
Local URL: http://localhost:${var.host_port}

This file simulates infrastructure output.
In a real project, Terraform could create a server, network, database, or cloud storage.
EOT
}
