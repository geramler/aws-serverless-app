output "s3_bucket" { value = module.s3.bucket_name }
output "dynamodb_table" { value = module.dynamodb.table_name }
output "sns_topic" { value = module.sns_sqs.sns_topic_arn }
output "sqs_queue" { value = module.sns_sqs.queue_name }
output "kinesis_stream" { value = module.kinesis.stream_name }
output "opensearch_endpoint" { value = module.opensearch.endpoint }