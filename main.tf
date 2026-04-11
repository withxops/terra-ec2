module "repo_srv_setup" {
  source = "./module"
  env = "prd"
  instance_type = "t3.micro"
  identity = "repo"
  }