def predict_single(customer):
    result = 0.67
    return float(result)

def lambda_handler(event, context):
    print("Parameters:", event)

    customer = event["customer"]
    prob = predict_single(customer)

    return {
        "churn_probability": prob,
        "churn": bool(prob >= 0.5)
    }
