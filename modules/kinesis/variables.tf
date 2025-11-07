variable "prefix" {
  description = "Prefix for resource names"
  type        = string
}

variable "iam_role_arn" {
  description = "ARN of the IAM role for Kinesis"
  type        = string
}

variable "opensearch_domain_arn" {
  description = "ARN of the OpenSearch domain"
  type        = string
  default     = ""
}

variable "backup_bucket_arn" {
  description = "ARN of the S3 bucket for backups"
  type        = string
  default     = ""
}

variable "common_tags" {
  description = "Common tags for all resources"
  type        = map(string)
  default     = {}
}
