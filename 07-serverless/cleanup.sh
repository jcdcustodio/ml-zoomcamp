#!/usr/bin/env bash

AWS_ACCOUNT_ID=$(aws sts get-caller-identity --profile mlzc | jq -r ".Account")
AWS_REGION="ap-southeast-1"

ECR_URI="${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.localhost:4566"

for fn in \
    churn-prediction \
    churn-prediction-docker \
    clothing-classifier-keras \
    clothing-classifier-pytorch
do
    aws lambda delete-function --function-name "$fn" --region ap-southeast-1
done

for repo in \
    churn-prediction-lambda \
    clothing-lambda-keras \
    clothing-lambda-pytorch
do
    aws ecr delete-repository --repository-name "$repo" --force --region ap-southeast-1
done

docker compose down --remove-orphans

docker ps -a --filter "ancestor=${ECR_URI}/churn-prediction-lambda:v1" \
    --filter "ancestor=${ECR_URI}/churn-prediction-lambda:v2" \
    --filter "ancestor=${ECR_URI}/clothing-lambda-keras:v1" \
    --filter "ancestor=${ECR_URI}/clothing-lambda-pytorch:v1" \
    -q | xargs -r docker rm -f

docker rmi -f \
    churn-prediction-lambda \
    ${ECR_URI}/churn-prediction-lambda:v1 \
    ${ECR_URI}/churn-prediction-lambda:v2 \
    clothing-lambda-keras \
    ${ECR_URI}/clothing-lambda-keras:v1 \
    clothing-lambda-pytorch \
    ${ECR_URI}/clothing-lambda-pytorch:v1

docker ps -aq --filter "label=floci=true" | xargs -r docker rm -fv
docker volume ls -q --filter "label=floci=true" | xargs -r docker volume rm -f
docker network ls -q --filter "label=floci=true" | xargs -r docker network rm

rm -rf .floci