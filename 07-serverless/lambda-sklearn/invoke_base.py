import json
import os
import boto3


lambda_client = boto3.client(
    "lambda",
    endpoint_url=os.getenv("AWS_ENDPOINT_URL", "http://localhost:4566"),
    region_name=os.getenv("AWS_DEFAULT_REGION", "ap-southeast-1"),
)

with open("customer.json", "r") as f:
    customer = json.load(f)

response = lambda_client.invoke(
    FunctionName="churn-prediction",
    InvocationType="RequestResponse",
    Payload=json.dumps(customer),
)

result = json.loads(response["Payload"].read())
print(json.dumps(result, indent=2))