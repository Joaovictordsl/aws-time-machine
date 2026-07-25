data "aws_caller_identity" "current" {}

locals {
  state_bucket_name = coalesce(
    var.s3_bucket_name,
    "${var.project_name}-${data.aws_caller_identity.current.account_id}-${var.aws_region}-${var.environment}-tfstate"
  )
}

module "terraform_state_bucket" {
  source = "./modules/aws/s3"

  bucket_name        = local.state_bucket_name
  force_destroy      = false
  versioning_enabled = true

  tags = {
    Purpose = "terraform-state"
  }
}
