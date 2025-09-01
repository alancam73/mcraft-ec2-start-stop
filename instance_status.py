import json
import boto3

ec2 = boto3.client('ec2')

def lambda_handler(event, context):
    try:
        body = json.loads(event['body'] or '{}')
        instance_id = body.get('instanceId')
        
        if not instance_id:
            return {
                'statusCode': 400,
                'headers': {'Access-Control-Allow-Origin': '*'},
                'body': json.dumps({'error': 'instanceId is required'})
            }
        
        response = ec2.describe_instances(InstanceIds=[instance_id])
        instance = response['Reservations'][0]['Instances'][0]
        
        return {
            'statusCode': 200,
            'headers': {
                'Access-Control-Allow-Origin': '*',
                'Access-Control-Allow-Headers': 'Content-Type',
                'Access-Control-Allow-Methods': 'POST'
            },
            'body': json.dumps({
                'instanceId': instance_id,
                'state': instance['State']['Name'],
                'instanceType': instance['InstanceType']
            })
        }
    except Exception as e:
        return {
            'statusCode': 500,
            'headers': {'Access-Control-Allow-Origin': '*'},
            'body': json.dumps({'error': str(e)})
        }

if __name__ == '__main__':
    test_event = {'body': '{"instanceId": "i-0e8d07cc2a1cdc747"}'}
    result = lambda_handler(test_event, None)
    print(json.dumps(result, indent=2))
