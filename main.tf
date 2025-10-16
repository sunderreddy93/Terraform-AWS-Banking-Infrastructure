provider "aws" {
  region = var.region
}

resource "aws_vpc" "banking_vpc" {
  cidr_block = "10.10.0.0/16"
  tags = { Name = "${var.project}-vpc" }
}

resource "aws_subnet" "public" {
  vpc_id = aws_vpc.banking_vpc.id
  cidr_block = "10.10.1.0/24"
}

resource "aws_instance" "app" {
  ami           = "ami-0c94855ba95c71c99"
  instance_type = "t3.micro"
  subnet_id     = aws_subnet.public.id
  tags = { Name = "${var.project}-app" }
}
