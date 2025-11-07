import json
import boto3
import os

dynamodb = boto3.resource('dynamodb')
sns = boto3.client('sns')
table = dynamodb.Table(os.environ['TABLE_NAME'])
sns_topic_arn = os.environ['SNS_TOPIC_ARN']


def lambda_handler(event, context):
    s3 = boto3.client('s3')
    for record in event['Records']:
        bucket = record['s3']['bucket']['name']
        key = record['s3']['object']['key']
        obj = s3.get_object(Bucket=bucket, Key=key)
        data = json.loads(obj['Body'].read())
        table.put_item(Item=data)
        sns.publish(TopicArn=sns_topic_arn, Message=json.dumps(data))
    return {'status': 'processed'}