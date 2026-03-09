resource "aws_instance" "BastionHost" {
  ami                    = data.aws_ami.amiID1.id
  instance_type          = "t2.micro"
  key_name               = "dove-key"
  vpc_security_group_ids = [aws_security_group.BastionHost.id]
  subnet_id              = aws_subnet.publicSub-1.id

  tags = {
    Name = "BastionHost"
  }
}

resource "aws_instance" "webserver" {
  ami                    = data.aws_ami.amiID2.id
  instance_type          = "t2.micro"
  key_name               = "web-key"
  vpc_security_group_ids = [aws_security_group.webserver.id]
  subnet_id              = aws_subnet.privSub-1.id
  user_data              = file("userdata.sh")

  tags = {
    Name = "webserver"
  }
}

resource "aws_ec2_instance_state" "test" {
  instance_id = aws_instance.BastionHost.id
  state       = "running"
}