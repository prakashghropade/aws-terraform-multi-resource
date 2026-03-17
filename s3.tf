resource "aws_s3_bucket" "devops-buckts" {
    for_each = var.bucket_name

    bucket = each.value
    tags = {
      Environment = var.env
      Name = each.value
    }
}