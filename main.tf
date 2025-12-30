provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "web" {
  ami           = "ami-0ecb62995f68bb549" # Amazon Linux 2
  instance_type = "t2.micro"
  key_name      = "mern"
  vpc_security_group_ids = ["sg-08ec648f764329b42"]

  tags = {
    Name = "terraform-ansible-demo"
  }
}

output "public_ip" {
  value = aws_instance.web.public_ip
}
