# AWS Serverless Application (Terraform + GitLab CI/CD)

A complete serverless data processing pipeline built with AWS Lambda, S3, DynamoDB, SNS, SQS, Kinesis, and OpenSearch, managed by Terraform and deployed automatically through GitLab CI/CD.

## 🚀 Architecture

1. Upload JSON to S3
2. S3 triggers Lambda → stores in DynamoDB → publishes to SNS
3. SNS → triggers another Lambda → pushes data to Kinesis
4. Kinesis → OpenSearch for analytics

## 🏗️ Deploy Locally

```bash
terraform init
terraform apply -auto-approve
```

## 🧪 Upload Sample Data

```bash
cd data
./upload_samples.sh
```

## 🧹 Destroy

```bash
terraform destroy -auto-approve
```

## 🦊 GitLab CI/CD Pipeline

| STAGE    | DESCRIPTION                            |
|----------|----------------------------------------|
| VALIDATE | Runs terraform validate and format checks |
| PLAN     | Generates execution plan               |
| APPLY    | Deploys resources on main              |
| DESTROY  | Manual teardown                        |

## 🔐 AWS Credentials

In GitLab → Settings → CI/CD → Variables, add:

- `AWS_ACCESS_KEY_ID`
- `AWS_SECRET_ACCESS_KEY`
- `AWS_DEFAULT_REGION`

## 🧠 Outputs

Run:

```bash
terraform output
```

to see bucket name, stream, table, and OpenSearch endpoint.

---

✅ Fully modular  
✅ Serverless & event-driven  
✅ Automated GitLab pipeline  
✅ Ready for production