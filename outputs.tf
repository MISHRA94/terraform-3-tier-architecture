# ======================================
# VPC Output
# ======================================

output "vpc_id" {

  description = "VPC ID"

  value = aws_vpc.main.id
}


# ======================================
# Public Subnets
# ======================================

output "public_subnet_ids" {

  description = "Public Subnet IDs"

  value = [
    aws_subnet.public_subnet_1.id,
    aws_subnet.public_subnet_2.id
  ]
}


# ======================================
# Private Subnets
# ======================================

output "private_subnet_ids" {

  description = "Private Subnet IDs"

  value = [
    aws_subnet.private_subnet_1.id,
    aws_subnet.private_subnet_2.id
  ]
}


# ======================================
# ALB DNS
# ======================================

output "alb_dns_name" {

  description = "Application Load Balancer DNS Name"

  value = aws_lb.alb.dns_name
}


# ======================================
# CloudFront URL
# ======================================

output "cloudfront_domain_name" {

  description = "CloudFront Distribution Domain Name"

  value = aws_cloudfront_distribution.app_cloudfront.domain_name
}


# ======================================
# RDS Endpoint
# ======================================

output "rds_endpoint" {

  description = "RDS MySQL Endpoint"

  value = aws_db_instance.mysql.endpoint
}


# ======================================
# Web Auto Scaling Group
# ======================================

output "web_asg_name" {

  description = "Web Auto Scaling Group Name"

  value = aws_autoscaling_group.web_asg.name
}


# ======================================
# App Auto Scaling Group
# ======================================

output "app_asg_name" {

  description = "App Auto Scaling Group Name"

  value = aws_autoscaling_group.app_asg.name
}