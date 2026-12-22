terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.1"
    }
  }
}
provider "docker" {}
resource "docker_image" "nginx" {
  name         = "nginx:alpine" //image name 
  keep_locally = false
}
resource "docker_network" "lab_net" {
  name = "vvce-iac-network"
}
resource "docker_container" "web_server" {
  image = docker_image.nginx.image_id
  name  = "vvce-web-server" // container name
  ports {
    internal = 80
    external = 8070
  }
  networks_advanced {
    name = docker_network.lab_net.name
  }
}


// Open the VS Code terminal and run: terraform init

// Run: terraform apply
// Type: yes
// Open http://localhost:8000 in a browser.

// Change external = 8000 to external = 8070 in main.tf.
// Run: terraform apply
// Type: yes
// Open http://localhost:8070 in a browser.

// Run: terraform destroy
// Type: yes

// docker images
//docker ps

//AMD64
