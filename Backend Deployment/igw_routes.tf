resource "aws_internet_gateway" "AppInternetGateway" {
	vpc_id = aws_vpc.AppVPC.id
	 
	tags = {
		Name = "AppInternetGateway"
	}
}

resource "aws_route_table" "AppRouteTable" {
	vpc_id = aws_vpc.AppVPC.id
	
	tags = {
		Name = "AppRouteTable"
	}
}

resource "aws_route" "AppInternetRoute" {
	route_table_id = aws_route_table.AppRouteTable.id
	destination_cidr_block = "0.0.0.0/0"
	gateway_id = aws_internet_gateway.AppInternetGateway.id
}

resource "aws_route_table_association" "AppSubnet1_Assoc" {
	subnet_id = aws_subnet.AppSubnet1.id
	route_table_id = aws_route_table.AppRouteTable.id
}

resource "aws_route_table_association" "AppSubnet2_Assoc" {
	subnet_id = aws_subnet.AppSubnet2.id
	route_table_id = aws_route_table.AppRouteTable.id
}
