# Create Connection
provider "aws" {
  region     = "us-west-1"
  access_key = "YOUR-ACCESS-KEY"
  secret_key = "YOUR-SECRET-KEY"
}

# Create VPC

resource "aws_vpc" "bg-remover-vpc" {
  cidr_block       = "10.0.0.0/16"
  instance_tenancy = "default"

  tags = {
    Name = "bg-remover"
  }
}

# Create subnet

resource "aws_subnet" "bg-remover" {
  vpc_id     = aws_vpc.bg-remover-vpc.id
  cidr_block = "10.0.1.0/24"

  tags = {
    Name = "bg-remover"
  }
}

# Creating EC2 instance

resource "aws_instance" "bg-remover-server" {
  ami           = "resolve:ssm:/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
  instance_type = "t3.micro"

  tags = {
    Name = "bg-remover-I"
  }
}