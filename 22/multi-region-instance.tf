provider "aws" {
        region = "ap-south-1"
}

provider "aws" {
        region = "ap-south-2"
}


resource "aws_instance" "mumbai" {
  ami           = "ami-0e38835daf6b8a2b9"
  instance_type = "t3.micro"
  key_name = "terraform"
  availability_zone = "ap-south-1a"

  tags = {
    Name = "mumbai-server"
  }
}

resource "aws_instance" "hydrabad" {
  ami           = "ami-0e38835daf6b8a2b9"
  instance_type = "t3.micro"
  key_name = "terraform"
  availability_zone = "ap-south-2a"

  tags = {
    Name = "hydrabad-server"
  }
}
