resource "aws_security_group" "web_sg" {
  name        = "sre-lab-web-sg"
  description = "Allow SSH and HTTP traffic"

  # SSH Access (Port 22) - For Management
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # In a real job, you'd put your specific IP here
  }

  # HTTP Access (Port 80) - For the App
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Outbound Traffic - Allow the EC2 to download updates from the internet
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1" # -1 means 'all protocols'
    cidr_blocks = ["0.0.0.0/0"]
  }
}