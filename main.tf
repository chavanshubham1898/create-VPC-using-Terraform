resource "aws_vpc" "main-vpc" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "main-vpc"
  }
}

resource "aws_subnet" "subnet" {
vpc_id = aws_vpc.main-vpc.id
cidr_block = "10.0.1.0/24"
map_public_ip_on_launch = true
tags = {
  Name = "Subnet-1"
}
}

resource "aws_subnet" "subnet-2" {
  vpc_id = aws_vpc.main-vpc.id
  cidr_block = "10.0.2.0/24"
  tags = {
    Name = "Subnet-2"
  }
}

resource "aws_instance" "FCT" {
  ami = "ami-0f559c3642608c138"
  instance_type = "t3.micro"
  vpc_security_group_ids = [aws_security_group.my-sg.id]
  subnet_id = aws_subnet.subnet.id
  key_name = "my-key"
}

resource "aws_security_group" "my-sg" {
    name = "terraform-vpc-sg"
    vpc_id = aws_vpc.main-vpc.id
  ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = [ "0.0.0.0/0" ]
  }
  ingress {
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  
}