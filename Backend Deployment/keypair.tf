terraform {
	required_providers {
		tls = {
			source = "hashicorp/tls"
			version = "~> 4.0"
		}
		local = {
			source = "hashicorp/local"
			version = "~> 2.0"
		}
	}
}

resource "tls_private_key" "my_ec2_key" {
	algorithm = "RSA"
	rsa_bits = 2048
}

resource "local_file" "my_ec2_key.pem" {
	filename = "/root/my-ec2-key.pem"
	content = tls_private_key.my_ec2_key.private_key_pem
	file_permission = "0400"
}

resource "aws_key_pair" "my_ec2_key" {
	key_name = "my-ec2-key"
	public_key = "tls_private_key.my_ec2_key.public_key_openssh
}

#ssh -i /root/my-ec2-key.pem ec2-user@<public_ip>
