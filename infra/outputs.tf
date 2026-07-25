output "terraform_state_bucket_name" {
  description = "Name of the S3 bucket created for Terraform state."
  value       = module.terraform_state_bucket.bucket_name
}

output "terraform_state_bucket_arn" {
  description = "ARN of the S3 bucket created for Terraform state."
  value       = module.terraform_state_bucket.bucket_arn
}
