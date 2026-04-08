# Cloud Run Upstream Sources Analysis

> **Assessment Date:** 2026-04-08
> **Repository:** `ctm-v1` — https://github.com/palanits/ctm-v1

This document records every upstream source inspected during the Cloud Run integration
discovery phase. For each source it documents what it is, why it matters, and how
(or whether) it should be brought into `ctm-v1`.

---

## Source 1 — `GoogleCloudPlatform/cloud-run-samples`

| Field | Value |
|---|---|
| URL | https://github.com/GoogleCloudPlatform/cloud-run-samples |
| License | **Apache 2.0** |
| Attribution required | Yes — retain LICENSE header in any copied file |
| Stars | ~298 |
| Last meaningful commit | Active (355 commits, maintained by Google) |
| Cloud Run type | Services **and** Jobs |
| Maturity | **Production-useful** — referenced directly in Google docs |

### What it solves

Provides minimal, tested, Google-maintained examples of:
- The smallest possible Cloud Run Service (HTTP compliant, multi-arch Docker)
- The smallest possible Cloud Run Job (shell, exit-code driven)
- A real `service.yaml` manifest (multi-container sidecar pattern)
- A VPC-connected service
- A Cloud Storage volume-mount checker

### Relevant sub-folders

| Sub-folder | Relevance | Action |
|---|---|---|
| `helloworld-shell/` | Minimal Cloud Run Service — Dockerfile + shell server. Best Dockerfile baseline. | **Import as isolated example** |
| `jobs-shell/` | Minimal Cloud Run Job — same structure but for batch/completion workloads | **Import as isolated example** |
| `multi-container/hello-nginx-sample/` | Contains `service.yaml` — the declarative Cloud Run manifest format | **Adapt `service.yaml` as template** |
| `gcloud-report/` | Go service for posting build reports — too specific, no broad value | Reject |
| `vpc-sample/` | Python service behind VPC — too environment-specific | Reject |
| `volume-checker/` | Cloud Storage volume mount test — too infrastructure-specific | Reject |

### Risks

| Risk | Rating | Notes |
|---|---|---|
| Dependency drift | Low | `helloworld-shell` has zero language dependencies |
| Stale sample | Low | Google actively maintains |
| Conflicting conventions | Low | Shell scripts, Dockerfiles — no framework opinions |
| Licensing | None | Apache 2.0, retain headers |

### Decision

**Option B — partial import** of `helloworld-shell/` and `jobs-shell/` as isolated examples
under `examples/cloudrun/`. The `service.yaml` from `multi-container/` will be adapted
(Option A reimplementation) into a generic template.

---

## Source 2 — `google-github-actions/deploy-cloudrun`

| Field | Value |
|---|---|
| URL | https://github.com/google-github-actions/deploy-cloudrun |
| License | **Apache 2.0** |
| Attribution required | Yes — workflow comment with action version |
| Stars | ~579 |
| Last meaningful commit | Active (314 commits, official Google GitHub Actions team) |
| Cloud Run type | Services **and** Jobs |
| Maturity | **Production-ready** — published on GitHub Actions Marketplace |

### What it solves

A single GitHub Action that wraps `gcloud run deploy` with:
- Workload Identity Federation authentication (no long-lived service-account keys)
- Image, source, or declarative YAML deployment modes
- Env var and secret injection
- Traffic splitting / canary control
- Job execution support

### Relevant files

| File | Relevance | Action |
|---|---|---|
| `README.md` — usage snippet | Canonical workflow pattern for CI/CD | **Reimplemented** as annotated workflow template |
| `action.yml` | Defines action inputs — useful reference | Document only |
| `example-app/` | Minimal Node.js test app | Reject (not needed for ctm-v1) |

### Key workflow pattern (to be reimplemented)

```yaml
- uses: 'google-github-actions/auth@v3'
  with:
    workload_identity_provider: '${{ vars.WIF_PROVIDER }}'
    service_account: '${{ vars.SA_EMAIL }}'

- uses: 'google-github-actions/deploy-cloudrun@v3'
  with:
    service: '${{ vars.SERVICE_NAME }}'
    image: '${{ vars.IMAGE }}'
    region: '${{ vars.REGION }}'
```

### Risks

| Risk | Rating | Notes |
|---|---|---|
| Action version pinning | Medium | Always pin to `@v3` not `@latest` |
| Workload Identity Federation setup | High effort | Requires GCP-side setup before workflow runs |
| Accidental production coupling | **High if unwatched** | Template must explicitly say "do not activate" |
| Node 24 runner requirement | Low | Standard GitHub-hosted runners support it |

### Decision

**Option A — reimplemented** as an annotated, placeholder GitHub Actions workflow template
stored under `examples/cloudrun/github-actions/`. It will contain placeholder variable
names and explicit comments that it must not be wired into production without completing
prerequisites.

---

## Source 3 — `GoogleCloudPlatform/jobs-demos`

| Field | Value |
|---|---|
| URL | https://github.com/GoogleCloudPlatform/jobs-demos |
| License | **Apache 2.0** — "not an official Google product" |
| Attribution required | Yes — retain LICENSE header |
| Stars | ~81 |
| Last meaningful commit | 29 commits — less actively maintained than cloud-run-samples |
| Cloud Run type | **Jobs only** |
| Maturity | Demo-level but architecturally instructive |

### What it solves

Shows Cloud Run Jobs for four realistic use-cases:
- `screenshot/` — headless Chrome screenshot capture
- `user-journeys/` — Playwright E2E replay
- `invoice-processing-pipeline/` — Document AI batch processing
- `parallel-processing/` — Parallel task splitting via `CLOUD_RUN_TASK_INDEX`

### Relevant sub-folders

| Sub-folder | Relevance | Action |
|---|---|---|
| `parallel-processing/` | Demonstrates `CLOUD_RUN_TASK_INDEX` / `CLOUD_RUN_TASK_COUNT` — the core Jobs parallelism primitive | Document pattern, reference only |
| `screenshot/` | Full working demo but requires Chrome + specific GCS buckets | Reject — too environment-specific |
| `invoice-processing-pipeline/` | Requires Document AI API, specific GCS structure | Reject — too environment-specific |
| `user-journeys/` | Requires Playwright + GCS | Reject — too environment-specific |

### Risks

| Risk | Rating | Notes |
|---|---|---|
| Dependency drift | Medium | Demos use Python/JS with specific library versions |
| Environment coupling | High | All demos assume specific GCP resources exist |
| Stale sample | Medium | 29 commits, lower maintenance cadence |

### Decision

**Documentation only** — the `parallel-processing` Jobs pattern will be described
in `docs/cloudrun-import-plan.md` as a reference architecture. No files will be
imported from this repo at this stage.

---

## Source 4 — `saiyam1814/awesome-cloudrun`

| Field | Value |
|---|---|
| URL | https://github.com/saiyam1814/awesome-cloudrun |
| License | Not explicitly stated (community repo) |
| Attribution required | Unknown / unclear |
| Stars | ~1 (very low — appears to be a personal mirror) |
| Last meaningful commit | 265 commits but content appears to be from 2019–2020 |
| Cloud Run type | Links only — Services focus |
| Maturity | **Stale** — most linked samples are 4–6 years old |

### What it solves

A curated link list of Cloud Run articles, tutorials, and sample repos organised by
language and topic. No deployable code.

### Risks

| Risk | Rating | Notes |
|---|---|---|
| Stale links | High | Most content is from 2019–2020; APIs have changed |
| License ambiguity | Medium | No LICENSE file |
| Low authority | High | 1 star, unclear maintenance |

### Decision

**Rejected.** The better-maintained canonical equivalent is
[steren/awesome-cloud-run](https://github.com/steren/awesome-cloud-run) (referenced
by this repo as its origin). Neither will be imported. Links of value have been
incorporated into this document and `cloudrun-import-plan.md`.

---

## Source 5 — Google Cloud Blog: Deploy to Cloud Run with GitHub Actions

| Field | Value |
|---|---|
| URL | https://cloud.google.com/blog/products/devops-sre/deploy-to-cloud-run-with-github-actions |
| Type | Official Google Cloud blog article |
| Authors | Andrew Chasin (Cloud Infrastructure Engineer), Rawan Badawi (Reliability Engineer) |
| License | No code to license — prose/pattern reference |
| Cloud Run type | Services (multi-environment) |
| Maturity | **Production reference architecture** |

### What it describes

A full multi-environment GitHub Actions pipeline:

1. **CI stage** — build artifact → Dockerise → push to Artifact Registry  
2. **CD stage** — caller workflow calls a reusable workflow per environment  
3. **Release approval** — GitHub Environments with branch protection rules  
4. **Deploy stage** — `envsubst` tokenises `service.yaml` → `deploy-cloudrun@v3` deploys  
5. **Gradual rollout** — traffic splitting defined in `service.yaml`

**Required GCP roles documented:**
- `roles/artifactregistry.writer`
- `roles/iam.serviceAccountUser`
- `roles/run.admin`
- `roles/iam.workloadIdentityUser`

### Risks

| Risk | Rating | Notes |
|---|---|---|
| Article may age | Medium | Blog posts are not versioned; action APIs evolve |
| Assumes Workload Identity Federation | Medium | Significant GCP-side setup required |
| Multi-project complexity | Medium | Caller/reusable pattern adds YAML surface area |

### Decision

**Documentation and reimplementation (Option A).** The workflow pattern, IAM role list,
and service YAML approach from this article inform the annotated template that will be
created in `examples/cloudrun/github-actions/`.

---

## Licensing Summary

| Source | License | Action Required |
|---|---|---|
| `cloud-run-samples` | Apache 2.0 | Retain LICENSE header in any copied file |
| `deploy-cloudrun` action | Apache 2.0 | Attribute version in workflow comment |
| `jobs-demos` | Apache 2.0 | Retain LICENSE header if any file is copied |
| `awesome-cloudrun` | None stated | **Do not copy — rejected** |
| Google Cloud Blog | No copyable code | No action required |

---

## Summary Verdict

| Source | Import Decision |
|---|---|
| `cloud-run-samples` | ✅ Partial import — `helloworld-shell/`, `jobs-shell/` |
| `deploy-cloudrun` action | ✅ Reimplemented — annotated workflow template |
| `jobs-demos` | 📄 Documentation reference only |
| `awesome-cloudrun` | ❌ Rejected — stale, low authority |
| Google Cloud Blog | ✅ Reimplemented — informs service.yaml template and workflow |
