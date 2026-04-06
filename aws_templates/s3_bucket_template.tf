resource "random_id" "bucket_suffix" {
  byte_length = 6
}

resource "aws_s3_bucket" "my_app_bucket" {
  bucket = "${var.my_env}-app-bucket-${random_id.bucket_suffix.hex}"
  tags = {
    Name        = "${var.my_env}-app-bucket"
    Environment = var.my_env
  }
  # Prevent Terraform from trying restricted attributes
  lifecycle {
    ignore_changes = [object_lock_configuration, ]
  }
}