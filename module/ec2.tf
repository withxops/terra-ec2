resource "aws_key_pair" "connect_key" {
  key_name = "${var.env}-${var.identity}-key"
  public_key = file("terrakey.pub")
}

resource "aws_security_group" "instance_sg" {
    name = "${var.env}-${var.identity}-sg"
    description = "${var.env}-${var.identity}-sg"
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
      Name = "${var.env}-${var.identity}-sg"
      Environment = "${var.env}"
    }

}

resource "aws_instance" "instance" {
    key_name = aws_key_pair.connect_key.key_name
    instance_type = var.instance_type
    ami = data.aws_ami.rhel10.id
    vpc_security_group_ids = [aws_security_group.instance_sg.id]
    subnet_id = data.terraform_remote_state.vpc.outputs.public_subnets[0]
    user_data = file("${path.root}/${var.identity}.sh")
    depends_on = [ aws_security_group.instance_sg ]
  root_block_device {
    volume_size = var.env == "dev" ? 12 : 10
    volume_type = "gp3"
  }
  ebs_block_device {
    device_name = "/dev/sdb"
    volume_size = 15
    volume_type = "gp3"
    delete_on_termination = true
  }
tags = {
  Name = "${var.identity}"
  Environment= var.env
}
}
