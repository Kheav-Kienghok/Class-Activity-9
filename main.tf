locals {
  amazon = "ami-01b14b7ad41e17ba4" # Amazon Linux 2023 (example)
  ubuntu = "ami-0ec10929233384c7f" # Ubuntu 24.04 LTS (example)
}

locals {
  v1 = "gp3"
  v2 = "gp2"
}

module "dev-ec2" {
  source           = "./aws_templates"
  my_env           = "aupp-dev"
  instance_type    = "t3.micro"
  ami_id           = local.ubuntu
  root_volume_size = 8
  root_volume_type = local.v2
  instance_count   = 1
}

module "stg-ec2" {
  source           = "./aws_templates"
  my_env           = "aupp-stg"
  instance_type    = "t3.small"
  ami_id           = local.amazon
  root_volume_size = 10
  root_volume_type = local.v1
  instance_count   = 1
}

module "prd-ec2" {
  source           = "./aws_templates"
  my_env           = "aupp-prd"
  instance_type    = "t3.medium"
  ami_id           = local.ubuntu
  root_volume_size = 12
  root_volume_type = local.v2
  instance_count   = 2
}