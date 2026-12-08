variable "aws_region" {
  type    = string
  default = "eu-west-2"
}

variable "project_name" {
  type    = string
  default = "pulseboard"
}

variable "image_tag" {
  type        = string
  description = "Immutable Docker tag pushed to ECR"
}

variable "ec2_instance_type" {
  type    = string
  default = "t3.micro"
}
