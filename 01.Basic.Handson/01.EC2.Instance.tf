terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.16"
    }
  }
  required_version = ">= 1.3.0"
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "my_ec2_instance" {
  ami           = "ami-03131b864b200af53" # Amazon Linux 2 AMI
  instance_type = "t2.nano"

  tags = {
    Name = "MyEC2Instance_updated"
  }
}