# Auto Scaling Group

resource "aws_autoscaling_group" "public_asg" {

  name = "public-asg"

  desired_capacity = 2
  max_size         = 4
  min_size         = 2

  vpc_zone_identifier = [
    aws_subnet.public_1.id,
    aws_subnet.public_2.id
  ]

  target_group_arns = [
    aws_lb_target_group.public_tg.arn
  ]

  health_check_type = "EC2"

  launch_template {
    id      = aws_launch_template.public_lt.id
    version = "$Latest"
  }

  tag {
    key                 = "Name"
    value               = "Public-Web-Server"
    propagate_at_launch = true
  }
}