# EC2 Instance Manager

A simple static S3 website to manage EC2 instances via Lambda functions and API Gateway.

## Architecture

- **S3 Static Website**: Simple HTML page with JavaScript
- **API Gateway**: 3 REST endpoints (start-instance, stop-instance, instance-status)
- **Lambda Functions**: Python functions to manage EC2 instances
- **IAM Role**: Permissions for Lambda to manage EC2 instances

## Files

- `index.html` - Static website with management interface
- `start_instance.py` - Lambda function to start EC2 instances
- `stop_instance.py` - Lambda function to stop EC2 instances  
- `instance_status.py` - Lambda function to get instance status
- `infrastructure.yaml` - CloudFormation template for API Gateway and assoc Lambda functions
- `s3-cloudfront.yaml` - CloudFormation template to make static S3 website backed by CloudFront with OAC
- `deploy.sh` - Deployment script

## IAM Role Requirements

The Lambda execution role needs these permissions:
- `ec2:StartInstances` - To start EC2 instances
- `ec2:StopInstances` - To stop EC2 instances
- `ec2:DescribeInstances` - To get instance status
- Basic Lambda execution permissions for CloudWatch logs

## Deployment

1. Ensure AWS CLI is configured with appropriate permissions
2. Run the deployment script:
   ```bash
   ./deploy.sh
   ```

## Usage

1. Open the website URL provided after deployment
2. Enter an EC2 instance ID (e.g., i-1234567890abcdef0) or change default in index.html
3. Use the buttons to start, stop, or check status of the instance

## API Endpoints

- `POST /start-instance` - Start an EC2 instance
- `POST /stop-instance` - Stop an EC2 instance  
- `POST /instance-status` - Get instance status

All endpoints expect JSON body: `{"instanceId": "i-1234567890abcdef0"}`
