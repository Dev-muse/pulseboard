output "alb_url" {
  value = "http://${aws_lb.web.dns_name}"
}

output "ecr_repository_url" {
  value = aws_ecr_repository.web.repository_url
}

output "ec2_instance_id" {
  value = aws_instance.ops_ec2.id
}
