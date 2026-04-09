variable "env" {
  description = "This is the environment of infra app"
  type = string
}

variable "key_name" {
  description = "This is the key name for keypair in EC2"
  type = string  
}

variable "instance_count" {
  description = "This is the instance count for EC2 instance"
  type = number
}

variable "instance_type" {
  description = "This is the instance type required for ec2  instance"
  type = string
}

variable "ec2_ami_id" {
  description = "This is the ami id for ec2 instance"
  type = string
}
