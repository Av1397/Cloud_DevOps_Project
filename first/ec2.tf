# EC2 instance

resource "aws_instance" "web" {
  ami           = var.ami
  instance_type = var.instance_type
  subnet_id = aws_subnet.public_subnet.id
  user_data = file("${path.module}/user_data.ssh")
  vpc_security_group_ids = [aws_security_group.vpc-web.id]

  tags = {
    Name = "vpc_ec2"
  }
}


# Security group

resource "aws_security_group" "vpc-web" {
  name        = "vpc-web"
  description = "Allow HTTP traffic"
  vpc_id      = aws_vpc.custom_vpc.id
  ingress {
    description = "Allow Port 80"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    description = "Allow Port 443"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }  
  egress {
    description = "Allow all ip and ports outbound"    
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "vpc-web"
  }
}