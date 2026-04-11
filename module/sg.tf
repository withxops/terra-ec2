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