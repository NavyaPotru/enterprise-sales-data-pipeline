resource "aws_iam_role" "scheduler_role" {
  name = "EventBridgeScheduler-GlueWorkflowRole"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = "scheduler.amazonaws.com"
        }
        Action = "sts:AssumeRole"
      }
    ]
  })
}

resource "aws_iam_role_policy" "scheduler_glue_policy" {
  name = "StartEnterpriseSalesGlueWorkflow"
  role = aws_iam_role.scheduler_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "glue:StartWorkflowRun"
        ]
        Resource = aws_glue_workflow.enterprise_sales.arn
      }
    ]
  })
}

resource "aws_scheduler_schedule" "daily_enterprise_sales" {
  name = "daily-enterprise-sales-workflow"

  flexible_time_window {
    mode = "OFF"
  }

  schedule_expression          = "cron(0 8 * * ? *)"
  schedule_expression_timezone = "America/Chicago"

  target {
    arn      = "arn:aws:scheduler:::aws-sdk:glue:startWorkflowRun"
    role_arn = aws_iam_role.scheduler_role.arn

    input = jsonencode({
      Name = aws_glue_workflow.enterprise_sales.name
    })
  }
}
