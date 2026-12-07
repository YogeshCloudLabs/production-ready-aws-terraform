output "terraform_state_bucket" {
  description = "S3 bucket for remote Terraform state"
  value       = aws_s3_bucket.terraform_state.bucket
}

output "aws_account_id" {
  description = "AWS account ID"
  value       = data.aws_caller_identity.current.account_id
}