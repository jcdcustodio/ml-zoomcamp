#!/usr/bin/env bash

IMAGE_NAME="clothing-lambda-pytorch"
AWS_REGION="ap-southeast-1"

AWS_ACCOUNT_ID=$(aws sts get-caller-identity --profile mlzc | jq -r ".Account")

# run it only once
# aws ecr create-repository \
#   --endpoint-url "http://localhost:4566" \
#   --repository-name ${IMAGE_NAME} \
#   --region ${AWS_REGION}

ECR_URI="${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.localhost:4566"

aws ecr get-login-password \
  --region ${AWS_REGION} \
  | docker login --username AWS --password-stdin ${ECR_URI}

IMAGE_URI="${ECR_URL}/${IMAGE_NAME}:v1"

docker build -t ${IMAGE_NAME} .
docker tag ${IMAGE_NAME} ${IMAGE_URI}
docker push ${REMOTE_IMAGE_TAG}