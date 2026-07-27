# ==========================================
# Web Auto Scaling Group
# ==========================================

resource "aws_autoscaling_group" "web_asg" {

  name = "web-auto-scaling-group"

  min_size         = 2
  desired_capacity = 2
  max_size         = 4

  vpc_zone_identifier = [
    aws_subnet.public_subnet_1.id,
    aws_subnet.public_subnet_2.id
  ]

  launch_template {
    id      = aws_launch_template.web_lt.id
    version = "$Latest"
  }

  target_group_arns = [
    aws_lb_target_group.web_tg.arn
  ]

  health_check_type = "ELB"

  tag {
    key                 = "Name"
    value               = "Web-Server"
    propagate_at_launch = true
  }
}


# ==========================================
# App Auto Scaling Group
# ==========================================

resource "aws_autoscaling_group" "app_asg" {

  name = "app-auto-scaling-group"

  min_size         = 2
  desired_capacity = 2
  max_size         = 4

  vpc_zone_identifier = [
    aws_subnet.private_subnet_1.id,
    aws_subnet.private_subnet_2.id
  ]

  launch_template {
    id      = aws_launch_template.app_lt.id
    version = "$Latest"
  }

  health_check_type = "EC2"

  tag {
    key                 = "Name"
    value               = "App-Server"
    propagate_at_launch = true
  }
}
