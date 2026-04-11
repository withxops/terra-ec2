module "dev_infra_app" {
  source = "git::https://github.com/withxops/terra-ec2.git//modules"
  env = "prd"
  instance_type = "t3.micro"
}