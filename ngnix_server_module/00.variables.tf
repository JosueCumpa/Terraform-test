#variables
variable "ami_id"{
  description = "The AMI ID for the EC2 instance"
  type        = string
  default     = "ami-0c398cb65a93047f2"
}
variable "instance_type"{
  description = "The instance type for the EC2 instance"
  type        = string
  default     = "t3.micro"
}

variable "server_name"{
  description = "The name of the EC2 instance"
  type        = string
  default     = "nginx-server"
}

variable "environment"{
  description = "The environment tag for the EC2 instance"
  type        = string
  default     = "test"
}