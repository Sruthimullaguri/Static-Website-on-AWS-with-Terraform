output "public_ip" {
  description = "Public IP address of the EC2 web server"
  value = aws_instance.web_server.public_ip
}

output "website_url" {
  description = "Website URL"
  value       = "http://${aws_instance.web_server.public_ip}"
}

output "bucket_name" {
  description = "Name of the S3 bucket"
  value = aws_s3_bucket.project_bucket.bucket
}

output "vpc_id" {
  description = "ID of the VPC"
  value = aws_vpc.main.id
}
