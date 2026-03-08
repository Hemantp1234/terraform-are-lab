# Find the latest Amazon Linux 2023 AMI
data "aws_ami" "latest_al2023" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }
}

resource "aws_instance" "web_server" {
  ami                    = data.aws_ami.latest_al2023.id
  instance_type          = "t3.micro"
  vpc_security_group_ids = [aws_security_group.web_sg.id] # From Hour 1

  # This script runs as 'root' on the first boot
  user_data = <<-EOF
              #!/bin/bash
              dnf update -y
              dnf install -y httpd
              systemctl start httpd
              systemctl enable httpd
              echo "<h1>SRE Lab: Automated by Terraform</h1>" > /var/www/html/index.html
              EOF

  tags = {
    Name        = "SRE-Automated-Web"
    ManagedBy   = "Terraform"
  }
}

# Output the Public IP so we can visit the site
output "web_public_ip" {
  value = aws_instance.web_server.public_ip
}