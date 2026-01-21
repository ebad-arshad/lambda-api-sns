resource "aws_sns_topic" "nasa_updates" {
  name = "nasa-daily-updates"
  tags = {
    Name = "nasa-daily-updates-${terraform.workspace}"
  }
}

resource "aws_sns_topic_subscription" "email_target" {
  topic_arn = aws_sns_topic.nasa_updates.arn
  protocol  = "email"
  endpoint  = var.email
}