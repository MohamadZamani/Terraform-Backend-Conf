resource "aws_eip" "EIP1" {
	domian = "vpc"
	
	tags = {
		Name = "EIP1"
	}
}

resource "aws_eip" "EIP2" {
	domian = "vpc"
	
	tags = {
		Name = "EIP2"
	}
}

resource "aws_eip_association" "EIP1_to_nw_interface1" {
	allocation_id = aws_eip.EIP1.id
	network_interface_id = aws_network_interface.nw_interface1.id
}

resource "aws_eip_association" "EIP2_to_nw_interface2" {
	allocation_id = aws_eip.EIP2.id
	network_interface_id = aws_network_interface.nw_interface2.id
}