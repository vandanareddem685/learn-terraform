resource "aws_instance" "provisioners" {
  instance_type          = "t3.micro"
  ami                    = "ami-0055977a6e828a4f4"
  vpc_security_group_ids = [aws_security_group.provisioners.id]

  # 1. Creation-time provisioner
  provisioner "local-exec" {
    command = "echo ${self.private_ip} > inventory.ini"
  }

  # 2. Creation-time provisioner
  provisioner "local-exec" {
    command = "echo Instance created"
  }

  

  # 4. Destroy-time provisioner
  provisioner "local-exec" {
    when    = destroy
    command = "echo 'Instance destroyed'"
  }

  connection {
    type        = "ssh"
    user        = "ec2-user"
    password = "DevOps321"
    host        = self.public_ip
  }

  # 3. Remote execution
  # provisioner "remote-exec" {
  #   inline = [
  #     "sudo dnf install nginx -y",
  #     "sudo systemctl enable nginx",
  #     "sudo systemctl start nginx"
  #   ]
  # }

  provisioner "file" {
    source      = "bootstrap.sh"
    destination = "/tmp/bootstrap.sh"
  }


  provisioner "remote-exec" {
  inline = [
    "chmod +x /tmp/bootstrap.sh",
    "sudo sh /tmp/bootstrap.sh"
  ]
}


   provisioner "remote-exec" {
    when = destroy
    inline = [
      "sudo systemctl start nginx"
    ]
  }

  tags = {
    Name = "roboshop-provisioners"
  }
}


resource "aws_security_group" "provisioners" {
  name        = "roboshop-provisioners"
  description = "Allow TLS inbound traffic and all outbound traffic"

  ingress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }

  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }

  tags = {
    Name = "roboshop-web"
  }
}