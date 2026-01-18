resource "aws_instance" "WebServer1" {
	ami = "ami-06c68f701d8090592"
	instance_type = "t2.micro"
	key_name = aws_key_pair.my_ec2_key.key_name
	
	network_interface {
		network_interface_id = aws_network_interface.nw_interface1.id
		device_index = 0
	}
	
	
	tags = {
		Name = "WebServer1"
	}
	
	# Ensures the ENI already has its Elastic IP association before instance is created
	depends_on = [aws_eip_association.EIP1_to_nw_interface1]
}

resource "aws_instance" "WebServer2" {
	ami = "ami-06c68f701d8090592"
	instance_type = "t2.micro"
	key_name = aws_key_pair.my_ec2_key.key_name
	
	network_interface {
		network_interface_id = aws_network_interface.nw_interface2.id
		device_index = 0
	}
	
	tags = {
		Name = "WebServer2"
	}
	
	# Ensures the ENI already has its Elastic IP association before instance is created
	depends_on = [aws_eip_association.EIP2_to_nw_interface2]
}