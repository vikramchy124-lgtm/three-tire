resource "aws_launch_template" "web" {
  name          = "three-tier-web-lt"
  image_id      = data.aws_ssm_parameter.ubuntu_ami.value
  instance_type = var.web_instance_type

  vpc_security_group_ids = [aws_security_group.web.id]

  tag_specifications {
    resource_type = "instance"
    tags = {
      Name = "three-tire-web"
      tier = "web"
    }
  }
}

resource "aws_autoscaling_group" "web" {
  name                      = "three-tier-web-asg"
  max_size                  = 4
  min_size                  = 2
  desired_capacity          = 2
  vpc_zone_identifier       = aws_subnet.main[*].id
  health_check_type         = "ELB"
  health_check_grace_period = 300
  target_group_arns         = [aws_lb_target_group.web.arn]
  launch_template {
    id      = aws_launch_template.web.id
    version = "$Latest"
  }

  depends_on = [aws_lb_listener.web]
}