provider "aws" {
  region = "ap-south-1"
}
resource "aws_instance" "dummy-resource" {
  ami           = "ami-0db56f446d44f2f09"
  instance_type = "t3.micro"
  key_name	= "terraform"
  availability_zone = "ap-south-1c"
  tags = {
    Name = "terra-form-server"
  }
}
