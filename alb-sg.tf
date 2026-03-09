resource "aws_security_group" "alb-sg" {
  name        = "alb-sg"
  description = "alb-sg"
  vpc_id      = aws_vpc.myvpc.id

  tags = {
    Name = "alb-sg"
  }
}

# All traffic from anywhere IPv4
resource "aws_vpc_security_group_ingress_rule" "alb_all_ipv4" {
  security_group_id = aws_security_group.alb-sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # -1 means ALL traffic, ALL ports
}

# All traffic from anywhere IPv6
resource "aws_vpc_security_group_ingress_rule" "alb_all_ipv6" {
  security_group_id = aws_security_group.alb-sg.id
  cidr_ipv6         = "::/0"
  ip_protocol       = "-1" # -1 means ALL traffic, ALL ports
}

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv4" {
  security_group_id = aws_security_group.alb-sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv6" {
  security_group_id = aws_security_group.alb-sg.id
  cidr_ipv6         = "::/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}