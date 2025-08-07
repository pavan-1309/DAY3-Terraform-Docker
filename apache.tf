resource "docker_image" "apache" {
    name = "httpd:latest"
}

resource "docker_container" "apache_container" {
    image = docker_image.apache.image_id
    name  = "apache_container"
    
    ports {
        internal = 80
        external = 8081
    }
  
}

output "apache_container_details" {
    description = "Apache container name, image, ID and port"
    value = {
        name  = docker_container.apache_container.name
        image_name = docker_image.apache.name
        id    = docker_container.apache_container.id
        port  = docker_container.apache_container.ports[0].external
    }
}