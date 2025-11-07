import json
import boto3
import os

kinesis = boto3.client('kinesis')
stream_name = os.environ['KINESIS_STREAM_NAME']


def lambda_handler(event, context):
    for record in event['Records']:
        message = json.loads(record['Sns']['Message'])
        kinesis.put_record(
            StreamName=stream_name,
            Data=json.dumps(message),
            PartitionKey=message.get('id', 'default')
        )
    return {'status': 'sent'}