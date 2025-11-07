resource "aws_kinesis_stream" "main" {
  name             = "${var.prefix}-stream"
  shard_count      = 1
  retention_period = 24

  tags = var.common_tags
}

resource "aws_kinesis_firehose_delivery_stream" "opensearch" {
  name        = "${var.prefix}-firehose"
  destination = "opensearch"

  kinesis_source_configuration {
    kinesis_stream_arn = aws_kinesis_stream.main.arn
    role_arn           = var.iam_role_arn
  }

  opensearch_configuration {
    domain_arn = var.opensearch_domain_arn
    role_arn   = var.iam_role_arn
    index_name = "events"

    s3_configuration {
      role_arn   = var.iam_role_arn
      bucket_arn = var.backup_bucket_arn
    }
  }

  tags = var.common_tags
}