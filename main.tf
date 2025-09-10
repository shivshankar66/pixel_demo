provider "aws" {
  region = "ap-south-1"
}

resource "aws_instance" "nginx_server" {
  ami           = "ami-0861f4e788f5069dd"  # Updated AMI
  instance_type = "t3.micro"               # Updated instance type

  # User data में Nginx install और default page setup
  user_data = <<-EOF
              #!/bin/bash
              sudo apt-get update
              sudo apt-get install -y nginx
              echo "<h1>Hello from Terraform Nginx Page</h1>" | sudo tee /var/www/html/index.html
              sudo systemctl enable nginx
              sudo systemctl start nginx
              EOF

  tags = {
    Name = "NginxServer"
  }
}
