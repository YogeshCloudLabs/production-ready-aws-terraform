output "application_logs_bucket" {
  description = "S3 bucket for application logs"
  value       = aws_s3_bucket.logs.id
}