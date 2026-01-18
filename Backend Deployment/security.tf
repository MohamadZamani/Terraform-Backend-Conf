resource "aws_security_group" "WebTrafficSG" {
	name = "WebTrafficSG"
	description = "Allow web + ssh + MySQL traffic"
	vpc_id = aws_vpc.AppVPC.id
	
	tags = {
		Name = "WebTrafficSG"
	}
}

resource "aws_vpc_security_group_ingress_rule" "WebTrafficSG_http" {
	security_group_id = aws_security_group.WebTrafficSG.id
	cidr_ipv4 = "0.0.0.0/0"
	from_port = 80
	to_port = 80
	ip_protocol = "tcp"
}

resource "aws_vpc_security_group_ingress_rule" "WebTrafficSG_https" {
	security_group_id = aws_security_group.WebTrafficSG.id
	cidr_ipv4 = "0.0.0.0/0"
	from_port = 443
	to_port = 443
	ip_protocol = "tcp"
}

resource "aws_vpc_security_group_ingress_rule" "WebTrafficSG_ssh" {
	security_group_id = aws_security_group.WebTrafficSG.id
	cidr_ipv4 = "0.0.0.0/0"
	from_port = 22
	to_port = 22
	ip_protocol = "tcp"
}

resource "aws_vpc_security_group_ingress_rule" "WebTrafficSG_mysql" {
	security_group_id = aws_security_group.WebTrafficSG.id
	cidr_ipv4 = "0.0.0.0/0"
	from_port = 3306
	to_port = 3306
	ip_protocol = "tcp"
}

resource "aws_vpc_security_group_egress_rule" "WebTrafficSG_allow_all_outbound" {
	security_group_id = aws_security_group.WebTrafficSG.id
	cidr_ipv4 = "0.0.0.0/0"
	ip_protocol = "-1"
}