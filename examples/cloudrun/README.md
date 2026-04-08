# Cloud Run Examples & Patterns

This directory contains a collection of Cloud Run deployment examples and reference templates, curated for the `ctm-v1` project.

---

## 📂 Directory Structure

| Folder | Type | Description |
|---|---|---|
| [`helloworld-service/`](./helloworld-service/) | **Example** | Minimal HTTP server (Shell/Docker) |
| [`helloworld-job/`](./helloworld-job/) | **Example** | Minimal Batch Job (Shell/Docker) |
| [`nginx-sidecar/`](./nginx-sidecar/) | **Example** | Multi-container with Nginx reverse proxy |
| [`video-encoding-job/`](./video-encoding-job/) | **Example** | GPU-accelerated video transcoding (FFmpeg) |
| [`gcloud-report-service/`](./gcloud-report-service/) | **Example** | Serverless Admin using `gcloud` CLI |
| `../../reference/cloudrun/` | **Reference** | Reusable templates for CI/CD and manifests |

---

## 🚀 Usage Guide

### 1. Exploration
Browse the `docs/` folder in the repository root to understand the selection criteria and architectural decisions behind these examples.

### 2. Smoke Testing
To verify your Google Cloud environment is ready, try deploying one of the isolated examples:
```bash
cd examples/cloudrun/helloworld-service
gcloud run deploy --source .
```

### 3. Implementation
When you are ready to implement the real application's deployment, use the files in `reference/cloudrun/` as your baseline. **Do not use the examples for production.**

---

## ⚖️ Licensing & Attribution

All examples in this directory are derived from official Google Cloud samples and are licensed under **Apache 2.0**.

- `GoogleCloudPlatform/cloud-run-samples`
- `google-github-actions/deploy-cloudrun`
- `GoogleCloudPlatform/jobs-demos`

Please retain the LICENSE headers found in the individual files.
