resource "aws_sns_topic" "enterprise_sales_alerts" {
  name = "enterprise-sales-alerts"
}

resource "aws_cloudwatch_log_metric_filter" "glue_failure_filter" {
  name           = "GlueJobFailureCount"
  log_group_name = "/aws-glue/jobs/error"

  pattern = "?ERROR ?Exception ?FAILED ?Failed"

  metric_transformation {
    name      = "GlueJobFailureCount"
    namespace = "EnterpriseSales"
    value     = "1"
  }
}

resource "aws_cloudwatch_metric_alarm" "glue_failure_alarm" {
  alarm_name          = "enterprise-sales-glue-failure-alarm"
  alarm_description   = "Alerts when Glue job failures are detected"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 1
  metric_name         = "GlueJobFailureCount"
  namespace           = "EnterpriseSales"
  period              = 300
  statistic           = "Sum"
  threshold           = 0

  alarm_actions = [
    aws_sns_topic.enterprise_sales_alerts.arn
  ]

  treat_missing_data = "notBreaching"
}
