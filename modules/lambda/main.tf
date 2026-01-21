resource "null_resource" "lambda_build" {
  triggers = {
    code_hash         = filebase64sha256("${path.module}/function/app.py")
    requirements_hash = filebase64sha256("${path.module}/function/requirements.txt")
  }

  provisioner "local-exec" {
    command = "bash ./scripts/build.sh"
  }
}

data "archive_file" "zip" {
  type        = "zip"
  source_dir = "${path.module}/function/dist"
  output_path = "${path.module}/function/function.zip"

  depends_on = [null_resource.lambda_build]
}

resource "aws_lambda_function" "nasa_api" {
  filename      = data.archive_file.zip.output_path
  function_name = "nasa_api"
  role          = var.iam_for_lambda.arn
  handler       = "app.lambda_handler"
  code_sha256   = data.archive_file.zip.output_base64sha256
  runtime       = "python3.12"
  environment {
    variables = {
      API_KEY = var.api_key
      SNS_TOPIC_ARN = var.nasa_updates.arn
    }
  }

  tags = {
    Name = "Nasa-Api-${terraform.workspace}"
  }
}

