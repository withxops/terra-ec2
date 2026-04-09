module "dev_infra_app" {
  source = "./module"
  env = "prd"
  key_name = "infra-key"
  instance_count = 2
  instance_type = "t3.micro"
  ec2_ami_id = "ami-05d2d839d4f73aafb" #Ubuntu
}