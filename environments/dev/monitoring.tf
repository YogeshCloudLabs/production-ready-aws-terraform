# CloudWatch CPU Alarm

resource "aws_cloudwatch_metric_alarm" "high_cpu" {
  alarm_name          = "${var.project_name}-high-cpu"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = 120
  statistic           = "Average"
  threshold           = 70

  alarm_description = "Triggers when average EC2 CPU exceeds 70%"

  dimensions = {
    AutoScalingGroupName = aws_autoscaling_group.app.name
  }
}