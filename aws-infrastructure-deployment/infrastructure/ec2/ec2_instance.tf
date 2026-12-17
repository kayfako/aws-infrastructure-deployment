# This module creates ec2 instance
resource "aws_instance" "production2" {
  ami                    = "ami-077b05da33b42e8ba"
  instance_type          = "t2.micro"
  subnet_id              = "subnet-072ead5a37d031f1e"
  vpc_security_group_ids = ["sg-0edf85a42ffe8dea1"]

  tags = {
    Name = "Prod_AppServer1"
  }
}

# This module creates ec2 instance
resource "aws_instance" "production1" {
  ami                    = "ami-077b05da33b42e8ba"
  instance_type          = "t2.micro"
  subnet_id              = "subnet-072ead5a37d031f1e"
  vpc_security_group_ids = ["sg-0edf85a42ffe8dea1"]

  tags = {
    Name = "Prod_AppServer2"
  }
}

# This module creates ec2 instance
resource "aws_instance" "production3" {
  ami                    = "ami-077b05da33b42e8ba"
  instance_type          = "t2.micro"
  subnet_id              = "subnet-072ead5a37d031f1e"
  vpc_security_group_ids = ["sg-0edf85a42ffe8dea1"]

  tags = {
    Name = "Prod_AppServer3"
  }
}
