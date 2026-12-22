resource "aws_vpc" "main" {
  #checkov:skip=CKV2_AWS_11:Lab example, flow logs are out of scope
  #checkov:skip=CKV2_AWS_12:Lab example, the default security group is not used
  cidr_block = "10.0.0.0/16"
}

resource "aws_subnet" "private" {
  vpc_id     = aws_vpc.main.id
  cidr_block = "10.0.1.0/24"
}

resource "aws_security_group" "web" {
  name        = "web-sg"
  description = "Allow SSH from the internal network only"
  vpc_id      = aws_vpc.main.id

  ingress {
    description = "SSH from inside the VPC"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}

resource "aws_network_interface" "web" {
  subnet_id       = aws_subnet.private.id
  security_groups = [aws_security_group.web.id]
}
