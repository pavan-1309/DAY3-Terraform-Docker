resource "docker_image" "nginx" {
  name = "nginx:latest"
  
}

resource "docker_container" "nginx" {
  image = docker_image.nginx.image_id
  name  = "nginx_container"
  
  ports {
    internal = 80
    external = 8080
    }
}

output "conatiner_details" {
  description = "container name, image, ID and port"
    value = {
        name  = docker_container.nginx.name
        image_name = docker_image.nginx.name
        id    = docker_container.nginx.id
        port  = docker_container.nginx.ports[0].external
    }
  
}