output "ec2_public_ip" {
  value = aws_instance.mern_backend.public_ip
}

output "s3_static_website_url" {
  value = aws_s3_bucket_website_configuration.frontend_site.website_endpoint
}
