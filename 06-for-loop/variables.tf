variable "environment"{
    default = "dev"
}

variable "project" {
    default = "roboshop"
  
}

variable "ami_id" {
  type        = string
  default     = "ami-0055977a6e828a4f4"
  description = "ami_id of the instance"
}

variable "instance_type" {
  type        = string
  default     = "t3.micro"
  description = "instance_type of the instance"

  validation {
    condition = contains(
      ["t3.medium", "t3.micro", "t3.small", "t3.large"],
      var.instance_type
    )

    error_message = "instance_type should be in t3.small, t3.micro, t3.medium, t3.large."
  }
}

variable "instances"{
    type = map
    default = {
      mongodb = {
        instance_type = "t3.micro"
        port_no = 27017
      },
      redis = {
        instance_type = "t3.micro"
        port_no = 6379
      }
      mysql = {
        instance_type = "t3.small"
        port_no = 3306
      },
      rabbitmq = {
        instance_type = "t3.micro"
        port_no = 5672
      },
      catalogue = {
        instance_type = "t3.micro"
        port_no = 8080
      },
      user = {
        instance_type = "t3.micro"
        port_no = 8080
      },
      cart = {
        instance_type = "t3.micro"
        port_no = 8080
      },
      shipping = {
        instance_type = "t3.micro"
        port_no = 8080
      },
      payment = {
        instance_type = "t3.micro"
        port_no = 8080
      },
      frontend = {
        instance_type = "t3.micro"
        port_no = 80
      }

    }
}

variable "zone_id" {
    default = "Z02394093N5U8D9PQSNO9"

  
}

variable "domain_name" {
    default = "practicedaws92s.online"
  
}