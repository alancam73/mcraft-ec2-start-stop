#!/bin/bash

# Deploy the S3 and CloudFront stack first
echo "Deploying S3 and CloudFront stack..."
aws cloudformation deploy \
    --template-file s3-cloudfront.yaml \
    --stack-name s3-cloudfront-stack \
    --capabilities CAPABILITY_IAM 

# Get the bucket name from the S3/CloudFront stack
BUCKET_NAME=$(aws cloudformation describe-stacks \
    --stack-name s3-cloudfront-stack \
    --query 'Stacks[0].Outputs[?OutputKey==`BucketName`].OutputValue' \
    --output text)

# Deploy the Lambda and API Gateway stack
echo "Deploying Lambda and API Gateway stack..."
aws cloudformation deploy \
    --template-file infrastructure.yaml \
    --stack-name ec2-manager-stack \
    --capabilities CAPABILITY_IAM 

# Get the outputs
API_URL=$(aws cloudformation describe-stacks \
    --stack-name ec2-manager-stack \
    --query 'Stacks[0].Outputs[?OutputKey==`ApiGatewayURL`].OutputValue' \
    --output text)


# Update the HTML file with the actual API Gateway URL
echo "Updating HTML file with API Gateway URL..."
sed -i "s|const API_BASE = 'https://YOUR_API_GATEWAY_URL/prod';|const API_BASE = '${API_URL}';|g" index.html

# Upload the HTML file to S3
echo "Uploading website files to S3..."
aws s3 cp index.html s3://${BUCKET_NAME}/

echo "Deployment complete!"
echo "API Gateway URL: ${API_URL}"
