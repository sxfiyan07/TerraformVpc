resource "aws_security_group" "BastionHost" {
  name        = "BastionHost"
  description = "BastionHost"
  vpc_id      = aws_vpc.myvpc.id

  tags = {
    Name = "BastionHost"
  }
}

resource "aws_vpc_security_group_ingress_rule" "allow_ssh" {
  security_group_id = aws_security_group.BastionHost.id
  cidr_ipv4         = "152.57.24.61/32"
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}

# fixed: wrong SG ref (allow_tls → BastionHost)
resource "aws_vpc_security_group_egress_rule" "allow_all_ipv4" {
  security_group_id = aws_security_group.BastionHost.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

resource "aws_vpc_security_group_egress_rule" "allow_all_ipv6" {
  security_group_id = aws_security_group.BastionHost.id
  cidr_ipv6         = "::/0"
  ip_protocol       = "-1"
}