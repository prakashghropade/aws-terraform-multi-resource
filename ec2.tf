# this is the  key pair (public and private) to connect with ec2 instance
resource "aws_key_pair" "devops-key-pair" {
    key_name = "terra-key"
    public_key = file("terra-key.pub")

    tags = {
      Environment = var.env
    }
}

# this is the default vpc group of the 
resource "aws_default_vpc" "devops-vpc" {
   
}

# this is the security  gorup for the ec2 instance
resource "aws_security_group" "devops-sg" {
    name = var.vpc_name
    description = "This is the vpc group for the devops"
    vpc_id = aws_default_vpc.devops-vpc.id

    # ingress for open he external port  to access instance

    ingress {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "ssh open"
    }

    ingress {
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "http open"
    }

    ingress {
        from_port = 443
        to_port = 443
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "https open"
    }

    # egress
    egress {
        from_port = 0
        to_port = 0
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "open for alll"
    }

}

# ec2 instance
resource "aws_instance" "devops-server" {

    for_each = var.instances
    depends_on = [ aws_security_group.devops-sg ]
    key_name = aws_key_pair.devops-key-pair.key_name
    security_groups = [aws_security_group.devops-sg.name]

    instance_type = each.value.instance_type
    ami = each.value.ami

    root_block_device {
      volume_size = each.value.volume_size
      volume_type = "gp3"
    }

    tags = {
      Environment = var.env
      Name = each.value.name
    }
  
}