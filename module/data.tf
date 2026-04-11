data "terraform_remote_state" "vpc" {
    backend = "s3"

    config = {
        bucket = "prd-withxops-demo-bucket"
        key = "vpc/terraform.tfstate"
        region = "ap-south-1"
    }
}

data "aws_ami" "rhel9" {
  most_recent = true
  owners      = ["309956199498"]  # Red Hat
  filter {
    name   = "name"
    values = ["RHEL-10.*_HVM-*"]
  }
  filter {
    name   = "architecture"
    values = ["x86_64"]
  }
}
