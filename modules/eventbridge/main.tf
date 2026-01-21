resource "aws_cloudwatch_event_rule" "daily_nasa_schedule" {
  name                = "nasa-api-daily-schedule"
  description         = "Triggers NASA API Lambda daily"
  schedule_expression = "cron(0/5 * * * ? *)"
  tags = {
    Name = "nasa-api-daily-schedule-${terraform.workspace}"
  }
}

resource "aws_cloudwatch_event_target" "trigger_lambda" {
  rule      = aws_cloudwatch_event_rule.daily_nasa_schedule.name
  target_id = "SendToLambda"
  arn       = var.nasa_api.arn
}

resource "aws_lambda_permission" "allow_cloudwatch" {
  statement_id  = "AllowExecutionFromCloudWatch"
  action        = "lambda:InvokeFunction"
  function_name = var.nasa_api.function_name
  principal     = "events.amazonaws.com"
  source_arn    = aws_cloudwatch_event_rule.daily_nasa_schedule.arn
}