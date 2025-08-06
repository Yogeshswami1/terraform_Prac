resource "aws_s3_bucket" "frontend_bucket" {
  bucket = "mern-frontend-static-site-unique"  # must be globally unique
}

resource "aws_s3_bucket_website_configuration" "frontend_site" {
  bucket = aws_s3_bucket.frontend_bucket.id

  index_document {
    suffix = "index.html"
  }
}
