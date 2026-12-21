variable "queue_name" { type = string }
variable "backlog" { type = number }

resource "aws_cloudwatch_metric_alarm" "backlog" {
  alarm_name          = "${var.queue_name}-backlog"
  namespace           = "AWS/SQS"
  metric_name         = "ApproximateNumberOfMessagesVisible"
  dimensions          = { QueueName = var.queue_name }
  comparison_operator = "GreaterThanThreshold"
  threshold           = var.backlog
  statistic           = "Maximum"
  period              = 60
  evaluation_periods  = 1
  treat_missing_data  = "notBreaching"
  actions_enabled     = false
  tags                = {}
}
