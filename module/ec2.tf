resource "aws_key_pair" "connect_key" {
  key_name = "${var.env}-${var.key_name}-key"
  public_key = file("terrakey.pub")
}

resource "aws_security_group" "infra_sg" {
    name = "${var.env}-infra-app-sg"
    description = "${var.env}-infra-app-sg"
    vpc_id = 	data.terraform_remote_state.vpc.outputs.vpc_id

    ingress {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "allowing ssh from anywhere"
    }

    ingress {
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "allowing http"
    }

    ingress {
        from_port = 2222
        to_port = 2222
        protocol =  "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "allowing port for ssh" 
    }

    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
        description = "allowing all"
    }
    tags = {
      Name = "${var.env}-infra-app-sg"
      Environment = "${var.env}"
    }

}

resource "aws_instance" "ec2_instance" {
    key_name = aws_key_pair.connect_key.key_name
    instance_type = var.instance_type
    ami = data.aws_ami.rhel9.id
    vpc_security_group_ids = [aws_security_group.infra_sg.id]
    subnet_id = data.terraform_remote_state.vpc.outputs.public_subnets[0]
    user_data = file("${path.root}/setup.sh")
  root_block_device {
    volume_size = var.env == "prd" ? 12 : 10
    volume_type = "gp3"
  }

tags = {
  Name = "ansible"
  Environment= var.env
}
}
