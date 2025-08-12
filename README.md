# GCP Cloud Run Text Analyzer

## Overview
This project is a simple FastAPI-based text analyzer deployed to GCP Cloud Run with Terraform and CI/CD via GitHub Actions.

**Services Used:**
- Cloud Run (Serverless container hosting)
- Artifact Registry (Container storage)
- Cloud Build (Build automation)
- IAM (Service account for least privilege)
- Terraform (Infrastructure as Code)

## Architecture
```
[GitHub Actions] -> [Artifact Registry] -> [Cloud Run]
```

## Setup
1. Clone the repo
2. Set up GCP project & enable required APIs
3. Store `GCP_PROJECT_ID` and `GCP_SA_KEY` in GitHub Secrets
4. Push to main branch to trigger deploy
