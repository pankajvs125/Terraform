provider "aws" {
  region = "ap-south-1"
}
resource "aws_instance" "example" {
  ami           = "ami-0e38835daf6b8a2b9"
  instance_type = "t3.micro"
  key_name	= "terraform"
  availability_zone = "ap-south-1b"  

  tags = {
    Name = "tf-volume"
  }
}

resource "aws_ebs_volume" "example" {
  availability_zone = "ap-south-1b"
  size              = 30

  tags = {
    Name = "tf-task"
  }
}
resource "aws_volume_attachment" "example" {
  device_name = "/dev/sdf"
  volume_id   = aws_ebs_volume.example.id
  instance_id = aws_instance.example.id
}
