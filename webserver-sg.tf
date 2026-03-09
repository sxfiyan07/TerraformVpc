resource "aws_security_group" "webserver" {
  name        = "webserver"
  description = "webserver"
  vpc_id      = aws_vpc.myvpc.id

  tags = {
    Name = "webserver"
  }
}

# Allow SSH only from BastionHost
resource "aws_vpc_security_group_ingress_rule" "allow_ssh_from_bastion" {
  security_group_id            = aws_security_group.webserver.id
  referenced_security_group_id = aws_security_group.BastionHost.id
  from_port                    = 22
  ip_protocol                  = "tcp"
  to_port                      = 22
}

# ✅ Allow HTTP from ALB only
resource "aws_vpc_security_group_ingress_rule" "allow_http_from_alb" {
  security_group_id            = aws_security_group.webserver.id
  referenced_security_group_id = aws_security_group.alb-sg.id
  from_port                    = 80
  ip_protocol                  = "tcp"
  to_port                      = 80
}

# Outbound all traffic
resource "aws_vpc_security_group_egress_rule" "webserver_allow_all_ipv4" {
  security_group_id = aws_security_group.webserver.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}