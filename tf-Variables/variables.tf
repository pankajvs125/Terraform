provider "aws" {
  region = "ap-south-1"
}
resource "aws_instance" "dummy" {
  count	= 5  #IT will create 5 instances
  ami           = "ami-0db56f446d44f2f09"
  instance_type = var.example 
  key_name      = "terraform"
  tags = {
    Name = "created-by-tf"
  }
}

variable "example" {
  type        = string
  default     = "t3.small"
}
