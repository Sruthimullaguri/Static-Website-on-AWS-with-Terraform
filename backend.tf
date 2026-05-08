# Remote state setup
#
# The S3 bucket for Terraform state must already exist before this is enabled.
# After creating a separate state bucket, update the bucket name and uncomment
# this block.
#
# terraform {
#   backend "s3" {
#     bucket = "your-terraform-state-bucket"
#     key    = "static-website/terraform.tfstate"
#     region = "us-east-1"
#   }
# }
