resource "aws_instance" "my_app_server" {
  count         = var.instance_count
  ami           = var.ami_id
  instance_type = var.instance_type
  root_block_device {
    volume_size = var.root_volume_size
    volume_type = var.root_volume_type
  }
  tags = {
    Name = "${var.my_env}-app-server"
  }
}