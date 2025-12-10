terraform {
 backend "s3" {
   bucket = "test-terraform-josue1"
   key    = "terraformpractice/terraform.tfstate"
   region = "us-east-1"
   }
}

module "nginx_server_dev" {
    source = "./ngnix_server_module"

    ami_id = "ami-0c398cb65a93047f2"
    instance_type = "t3.micro"
    server_name = "nginx-server-dev"
    environment = "dev"
}

module "nginx_server_qa" {
    source = "./ngnix_server_module"

    ami_id = "ami-0c398cb65a93047f2"
    instance_type = "t3.micro"
    server_name = "nginx-server-qa"
    environment = "qa"
}

#output the public IP of the instance
output "nginx_dev_ip" {
  description = "Direccion IP publica del servidor EC2"
  value = module.nginx_server_dev.server_public_ip
}

output "nginx_dev_dns" {
  description = "DNS publico del servidor EC2"
  value = module.nginx_server_dev.server_public_dns
}

output "nginx_qa_ip" {
  description = "Direccion IP publica del servidor EC2"
  value = module.nginx_server_qa.server_public_ip
}

output "nginx_qa_dns" {
  description = "DNS publico del servidor EC2"
  value = module.nginx_server_qa.server_public_dns
}