# Hello World Service (Shell)

A minimal Cloud Run Service that responds with "Hello World" using `nc` (netcat) and a simple shell script.

---

## 🛠️ Overview

- **Source:** [`GoogleCloudPlatform/cloud-run-samples`](https://github.com/GoogleCloudPlatform/cloud-run-samples/tree/main/helloworld-shell)
- **Runtime:** Alpine Linux + Netcat
- **Type:** Cloud Run Service (HTTP)

This example demonstrates the core requirement of a Cloud Run container: **it must listen for HTTP requests on the port specified by the `$PORT` environment variable.**

---

## 🚀 Deployment

### Using `gcloud`
You can deploy this directly from the source directory:
```bash
gcloud run deploy helloworld-shell \
  --source . \
  --allow-unauthenticated \
  --region us-central1
```

---

## 📄 License
Copyright 2021 Google LLC. Licensed under the Apache License, Version 2.0.
