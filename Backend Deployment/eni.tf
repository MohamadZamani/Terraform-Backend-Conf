resource "aws_network_interface" "nw_interface1" {
	subnet_id = aws_subnet.AppSubnet1.id
	security_group = [aws_security_group.WebTrafficSG.id]
	
	tags = {
		Name = "nw-interface1"
	}
}

resource "aws_network_interface" "nw_interface2" {
	subnet_id = aws_subnet.AppSubnet2.id
	security_group = [aws_security_group.WebTrafficSG.id]
	
	tags = {
		Name = "nw-interface2"
	}
}