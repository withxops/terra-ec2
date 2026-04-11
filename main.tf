module "dev_infra_app" {
  source = "./module"
  env = "prd"
  key_name = "infra-key"
  instance_count = 2
  instance_type = "t3.micro"
}