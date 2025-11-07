terraform {
  required_version = ">= 1.6.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.region
}

module "iam" {
  source      = "./modules/iam"
  prefix      = var.prefix
  common_tags = local.tags
}

module "dynamodb" {
  source      = "./modules/dynamodb"
  prefix      = var.prefix
  common_tags = local.tags
}

module "sns_sqs" {
  source      = "./modules/sns_sqs"
  prefix      = var.prefix
  common_tags = local.tags
}

module "kinesis" {
  source       = "./modules/kinesis"
  prefix       = var.prefix
  common_tags  = local.tags
  iam_role_arn = module.iam.lambda_role_arn
}

module "opensearch" {
  source      = "./modules/opensearch"
  prefix      = var.prefix
  common_tags = local.tags
}

module "lambda" {
  source         = "./modules/lambda"
  prefix         = var.prefix
  iam_role_arn   = module.iam.lambda_role_arn
  sns_topic_arn  = module.sns_sqs.sns_topic_arn
  dynamo_table   = module.dynamodb.table_name
  kinesis_stream = module.kinesis.stream_name
  common_tags    = local.tags
}

module "s3" {
  source              = "./modules/s3"
  prefix              = var.prefix
  lambda_function_arn = module.lambda.file_processor_arn
  common_tags         = local.tags
}