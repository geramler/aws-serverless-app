output "file_processor_arn" {
  description = "ARN of the file processor Lambda function"
  value       = aws_lambda_function.app_processor.arn
}

output "kinesis_publisher_arn" {
  description = "ARN of the Kinesis publisher Lambda function"
  value       = aws_lambda_function.kinesis_publisher.arn
}
