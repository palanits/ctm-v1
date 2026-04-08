# gcloud Report Service (Serverless Admin)

This example demonstrates the **"Serverless Admin"** pattern. It runs a Go-based HTTP service that, when triggered, executes a shell script using the **`gcloud` CLI** to generate a report of all Cloud Run services in the project and save it to Cloud Storage.

---

## 🛠️ Overview

- **Source:** [`GoogleCloudPlatform/cloud-run-samples`](https://github.com/GoogleCloudPlatform/cloud-run-samples/tree/main/gcloud-report)
- **Runtime:** Go 1.20 + Cloud SDK (slim)
- **Type:** Cloud Run Service (Administrative Automation)

This is a powerful pattern for creating internal tools that automate infrastructure tasks without giving developers direct CLI access to the production environment.

---

## 🚀 Deployment Requirements

### 1. Environment Variable
The service requires the `GCLOUD_REPORT_BUCKET` environment variable to be set to the name of a Cloud Storage bucket where the reports will be stored.

### 2. IAM Permissions
The Service Account running this service must have:
- `roles/run.viewer` (To list services)
- `roles/storage.objectAdmin` (To write reports to the bucket)

---

## 🚀 How to Run

### 1. Build and Push
```bash
gcloud builds submit --tag gcr.io/<PROJECT_ID>/gcloud-report .
```

### 2. Deploy
```bash
gcloud run deploy gcloud-report \
  --image gcr.io/<PROJECT_ID>/gcloud-report \
  --set-env-vars GCLOUD_REPORT_BUCKET=<YOUR_BUCKET_NAME> \
  --region us-central1
```

### 3. Trigger
Access the service URL. You can optionally filter by name using a query parameter:
`https://<SERVICE_URL>/?search=my-feature`

---

## 📄 License
Copyright 2020 Google LLC. Licensed under the Apache License, Version 2.0.
