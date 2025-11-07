variable "prefix" {
  description = "Prefix for resource names"
  type        = string
}

variable "iam_role_arn" {
  description = "ARN of the IAM role for Lambda functions"
  type        = string
}

variable "sns_topic_arn" {
  description = "ARN of the SNS topic"
  type        = string
}

variable "dynamo_table" {
  description = "Name of the DynamoDB table"
  type        = string
}

variable "kinesis_stream" {
  description = "Name of the Kinesis stream"
  type        = string
}

variable "common_tags" {
  description = "Common tags for all resources"
  type        = map(string)
  default     = {}
}
