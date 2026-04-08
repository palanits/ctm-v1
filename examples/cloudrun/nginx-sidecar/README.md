# Nginx Sidecar Sample (Multi-Container)

This example demonstrates the **Cloud Run Multi-container (sidecar)** pattern. It features an Nginx container acting as a reverse proxy for a simple "Hello World" application container.

---

## 🛠️ Overview

- **Source:** [`GoogleCloudPlatform/cloud-run-samples`](https://github.com/GoogleCloudPlatform/cloud-run-samples/tree/main/multi-container/hello-nginx-sample)
- **Pattern:** Ingress Sidecar (Nginx) + Application Container
- **Key Features:** 
    - Container startup dependencies (`hello` must start before `nginx`).
    - Config-as-a-Volume using Secret Manager.
    - Localhost communication between containers.

---

## 🚀 Deployment Requirements

### 1. Secret Manager Setup
Before deploying, you must create a secret in Google Cloud Secret Manager named `nginx_config` containing the contents of `nginx.conf`:

```bash
gcloud secrets create nginx_config --data-file="nginx.conf"
```

### 2. Deployment
Deploy using the declarative manifest:

```bash
gcloud run services replace service.yaml
```

---

## 📄 License
Copyright 2023 Google LLC. Licensed under the Apache License, Version 2.0.
