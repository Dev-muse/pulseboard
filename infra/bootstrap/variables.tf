variable "aws_region" {
  type    = string
  default = "eu-west-2"
}

variable "state_bucket_name" {
  type        = string
  description = "Globally unique S3 bucket name for Terraform state"
}

variable "github_repo" {
  type        = string
  description = "Format: owner/repo-name"
}

variable "github_branch" {
  type    = string
  default = "refs/heads/main"
}
