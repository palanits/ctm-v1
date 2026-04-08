# Video Encoding Job (GPU Accelerated)

This example demonstrates a high-performance, compute-intensive Cloud Run Job that uses **FFmpeg** and **NVIDIA NVENC** (GPU acceleration) to transcode video files.

---

## 🛠️ Overview

- **Source:** [`GoogleCloudPlatform/cloud-run-samples`](https://github.com/GoogleCloudPlatform/cloud-run-samples/tree/main/jobs-video-encoding)
- **Runtime:** CUDA-based Ubuntu image with FFmpeg compiled from source.
- **Type:** Cloud Run Job (Batch / Run-to-completion)

This is a realistic example of how to use Cloud Run for batch processing tasks that require specific binary tools and hardware acceleration.

---

## 🚀 Deployment Requirements

### 1. GPU Support
This Job is designed to run on Cloud Run with GPUs enabled. Currently, this requires using the `nvidia-l4` GPU family in supported regions.

### 2. File Access (Cloud Storage FUSE)
The script expects input files at `/inputs/` and writes output to `/outputs/`. The standard way to provide these is via **Cloud Storage FUSE** mounting.

---

## 🚀 How to Run

### 1. Build and Push
```bash
gcloud builds submit --tag gcr.io/<PROJECT_ID>/video-encoder .
```

### 2. Create the Job
```bash
gcloud run jobs deploy video-encoder \
  --image gcr.io/<PROJECT_ID>/video-encoder \
  --cpu 4 --memory 16Gi \
  --gpu 1 --gpu-type nvidia-l4 \
  --region us-central1
```

### 3. Execute
```bash
gcloud run jobs execute video-encoder \
  --args="input.mp4,output.mp4,-vcodec,h264_nvenc"
```

---

## 📄 License
Copyright 2023 Google LLC. Licensed under the Apache License, Version 2.0.
