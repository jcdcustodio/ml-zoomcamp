#!/usr/bin/env bash

IMAGE_NAME="churn-prediction-lambda"
AWS_REGION="ap-southeast-1"

AWS_ACCOUNT_ID=$(aws sts get-caller-identity --profile mlzc | jq -r ".Account")

# Get latest commit SHA and current datetime
# COMMIT_SHA=$(git rev-parse --short HEAD)
# DATETIME=$(date +"%Y%m%d-%H%M%S")
# IMAGE_TAG="${COMMIT_SHA}-${DATETIME}"

# run it only once
# aws ecr create-repository \
#   --endpoint-url "http://localhost:4566" \
#   --repository-name ${IMAGE_NAME} \
#   --region ${AWS_REGION}

ECR_URI="${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.localhost:4566"

aws ecr get-login-password \
  --region ${AWS_REGION} \
  | docker login --username AWS --password-stdin ${ECR_URI}

IMAGE_URI="${ECR_URI}/${IMAGE_NAME}:v1"

docker build -t ${IMAGE_NAME} .
docker tag ${IMAGE_NAME} ${IMAGE_URI}
docker push ${IMAGE_URI}