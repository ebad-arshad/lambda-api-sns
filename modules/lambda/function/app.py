import boto3
import requests
from datetime import datetime
import os

client = boto3.client('sns')
API_KEY = os.environ.get('API_KEY')
SNS_TOPIC_ARN = os.environ.get('SNS_TOPIC_ARN')

def lambda_handler(event, context):
    api = f"https://api.nasa.gov/planetary/apod?api_key={API_KEY}"

    r = requests.get(api).json()

    uploaded_date=datetime.now()

    email_body = f"""
✨ NASA Astronomy Picture of the Day ✨

Date: {r['date']}

Title: {r['title']}

Description: {r['explanation']}

Check it out here: {r['url']}

Uploaded Date: {uploaded_date.strftime("%Y-%m-%d %H:%M:%S")}
"""


    client.publish(
    TopicArn=SNS_TOPIC_ARN,
    Message=email_body,
    Subject="Today's Nasa Astronomy Picture of the Day.",
    MessageStructure='string'
)
    
    return {"status": "success"}