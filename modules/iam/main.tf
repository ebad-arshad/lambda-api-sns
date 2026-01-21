resource "aws_iam_role" "iam_for_lambda" {
  name = "iam_for_lambda"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "lambda.amazonaws.com"
        }
      }
    ]
  })

  tags = {
    Name = "iam_for_lambda_${terraform.workspace}"
  }
}

resource "aws_iam_role_policy_attachment" "lambda_logs" {
  role       = aws_iam_role.iam_for_lambda.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

data "aws_iam_policy_document" "data_lambda_policy_for_sns" {
  statement {
    effect = "Allow"
    actions = [
      "sns:Publish",
    ]

    resources = [
      var.nasa_updates.arn,
    ]
  }
}

resource "aws_iam_policy" "lambda_policy_for_sns" {
  name        = "Lambda-policy-for-sns-${terraform.workspace}"
  policy      = data.aws_iam_policy_document.data_lambda_policy_for_sns.json
  tags = {
    Name = "Lambda-policy-for-sns-${terraform.workspace}"
  }
}

resource "aws_iam_role_policy_attachment" "lambda_policy_for_sns_attach" {
  role       = aws_iam_role.iam_for_lambda.name
  policy_arn = aws_iam_policy.lambda_policy_for_sns.arn
}