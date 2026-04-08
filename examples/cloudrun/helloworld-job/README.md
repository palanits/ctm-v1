# Hello World Job (Shell)

A minimal Cloud Run Job that executes a shell script and exits.

---

## 🛠️ Overview

- **Source:** [`GoogleCloudPlatform/cloud-run-samples`](https://github.com/GoogleCloudPlatform/cloud-run-samples/tree/main/jobs-shell)
- **Runtime:** Alpine Linux
- **Type:** Cloud Run Job (Batch / Run-to-completion)

This example demonstrates the core requirement of a Cloud Run Job: **it must do work and exit with a non-zero exit code on failure, or zero on success.** It also shows how to leverage `CLOUD_RUN_TASK_INDEX` for parallelism.

---

## 🚀 Deployment

### Using `gcloud`
You can create and run this job from the source directory:

```bash
# 1. Create the job
gcloud run jobs deploy helloworld-job \
  --source . \
  --region us-central1

# 2. Execute the job
gcloud run jobs execute helloworld-job
```

---

## 📄 License
Copyright 2021 Google LLC. Licensed under the Apache License, Version 2.0.
