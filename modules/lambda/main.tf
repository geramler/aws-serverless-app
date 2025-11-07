data "archive_file" "app_processor" {
  type        = "zip"
  source_file = "${path.root}/lambda/app_processor.py"
  output_path = "${path.root}/lambda/app_processor.zip"
}

data "archive_file" "kinesis_publisher" {
  type        = "zip"
  source_file = "${path.root}/lambda/kinesis_publisher.py"
  output_path = "${path.root}/lambda/kinesis_publisher.zip"
}

resource "aws_lambda_function" "app_processor" {
  filename         = data.archive_file.app_processor.output_path
  function_name    = "${var.prefix}-app-processor"
  role             = var.iam_role_arn
  handler          = "app_processor.lambda_handler"
  source_code_hash = data.archive_file.app_processor.output_base64sha256
  runtime          = "python3.11"

  environment {
    variables = {
      TABLE_NAME    = var.dynamo_table
      SNS_TOPIC_ARN = var.sns_topic_arn
    }
  }

  tags = var.common_tags
}

resource "aws_lambda_function" "kinesis_publisher" {
  filename         = data.archive_file.kinesis_publisher.output_path
  function_name    = "${var.prefix}-kinesis-publisher"
  role             = var.iam_role_arn
  handler          = "kinesis_publisher.lambda_handler"
  source_code_hash = data.archive_file.kinesis_publisher.output_base64sha256
  runtime          = "python3.11"

  environment {
    variables = {
      KINESIS_STREAM_NAME = var.kinesis_stream
    }
  }

  tags = var.common_tags
}

resource "aws_sns_topic_subscription" "lambda_subscription" {
  topic_arn = var.sns_topic_arn
  protocol  = "lambda"
  endpoint  = aws_lambda_function.kinesis_publisher.arn
}

resource "aws_lambda_permission" "allow_sns" {
  statement_id  = "AllowSNSInvoke"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.kinesis_publisher.function_name
  principal     = "sns.amazonaws.com"
  source_arn    = var.sns_topic_arn
}