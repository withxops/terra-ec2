data "terraform_remote_state" "vpc" {
    backend = "s3"

    config = {
        bucket = "prd-withxops-demo-bucket"
        key = "vpc/terraform.tfstate"
        region = "ap-south-1"
    }
}