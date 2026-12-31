# variable "ami_id" {
#   type        = string
# #   default     = "ami-0055977a6e828a4f4"
#   description = "ami_id of the instance"
# }

variable "instance_type" {
  type        = map
  default     = {
    dev = "t3.micro"
    qa = "t3.small"
    prod = "t3.medium"
  }

}


variable "ec2_tags"{

    type = map
    default = {
        Name = "roboshop-workspaces-demo"
        environment = "dev"
        Terraform = "true"
        project = "roboshop"

    }
}

variable "cidr"{
    type = list
    default = ["0.0.0.0/0"]
}

variable "from_port"{
    type = number
    default = 0
}