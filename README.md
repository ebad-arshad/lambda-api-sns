# 🌌 NASA Daily Space Pulse

I built this project to automate my morning routine of checking out NASA's Astronomy Picture of the Day (APOD). Instead of remembering to visit their site, this serverless pipeline brings the cosmos directly to my inbox every single morning. It’s a fun blend of serverless architecture, infrastructure-as-code, and a love for space.

---

## 🛠 How It Works

The architecture is designed to be lightweight, cost-effective (mostly Free Tier), and fully automated:

1.  **The Alarm Clock**: Amazon EventBridge acts as a daily cron job, waking up the system every morning.
2.  **The Brain**: An AWS Lambda function (Python 3.12) reaches out to the NASA APOD API.
3.  **The Delivery**: The function parses the space-y goodness—title, description, and high-res image link—and hands it over to Amazon SNS.
4.  **The Result**: SNS sends out a beautifully formatted email to all subscribers.

---

## 🏗 The Tech Stack

I chose these tools to keep the deployment professional and reproducible:

*   **Infrastructure**: 100% Terraform. I used a modular approach to keep the code clean and reusable.
*   **Security**: IAM roles follow the principle of least privilege. The Lambda can *only* talk to the specific SNS topic it needs.
*   **Automation**: I wrote a custom `build.sh` script integrated into the Terraform lifecycle. It handles Python dependency isolation and packaging automatically, so I never have to worry about manually zipping code.

---

## 📂 Project Structure

```text
.
├── main.tf                 # The orchestrator (calls modules)
├── modules/
│   ├── eventbridge/        # The scheduler logic
│   ├── iam/                # Security roles & policies
│   ├── lambda/             # The Python engine & build logic
│   └── sns/                # The notification hub
├── environments/
│   └── dev/                # Where the variables live (tfvars)
└── scripts/
    └── build.sh            # The "glue" that packages our Python code
```

---

## 🚀 Get Your Own Space Pulse

If you want to deploy this yourself, here’s the path:

### 1. Prerequisites
*   An AWS account and the CLI configured.
*   Terraform installed on your machine.
*   A free NASA API Key (grab one at [api.nasa.gov](https://api.nasa.gov)).

### 2. Configuration
Create a `terraform.tfvars` file in `environments/dev/` with the following:
```hcl
api_key = "your_nasa_api_key"
email   = "your_email@example.com"
region  = "us-east-1"
```

### 3. Deploy
Run these commands to bring the infrastructure to life:
```bash
terraform init
terraform workspace new dev
terraform apply -var-file=environments/dev/terraform.tfvars
```

### 4. Confirm
Check your email! AWS SNS will send a confirmation link. You **must** click it to authorize the subscription, otherwise, the space pictures won't find their way to you.

---
*Created with ❤️ for the cosmos.*
