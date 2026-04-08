# Cloud Run Current State — `ctm-v1`

> **Discovery Date:** 2026-04-08
> **Repository:** `ctm-v1` (`c:/Develop/ctm-v1`)
> **Status:** Greenfield — repository is empty at time of assessment

---

## Summary

At the time of this assessment the `ctm-v1` repository is an **empty, newly-initialised Git repository**. There are no source files, Dockerfiles, CI/CD workflows, Terraform configurations, or deployment scripts present.

This document serves as the baseline "current state" record against which all future Cloud Run integration decisions will be measured.

---

## Discovery Checklist

| Artefact | Found? | Notes |
|---|---|---|
| `Dockerfile` / `Containerfile` | ❌ None | Repo is empty |
| Cloud Build config (`cloudbuild.yaml`) | ❌ None | — |
| GitHub Actions workflows (`.github/workflows/`) | ❌ None | — |
| Terraform files (`*.tf`, `terraform/`) | ❌ None | — |
| Deploy scripts (`deploy.sh`, `Makefile`, etc.) | ❌ None | — |
| Cloud Run service manifests (`service.yaml`) | ❌ None | — |
| Cloud Run Job manifests (`job.yaml`) | ❌ None | — |
| `gcloud` invocations (inline or in scripts) | ❌ None | — |
| `.env` / secrets handling | ❌ None | — |
| Existing CI/CD platform choice | ❌ None | Not yet determined |
| Registry / image build strategy | ❌ None | Not yet determined |

---

## Current Deployment Mechanism

**None.** There is no existing deployment mechanism to protect.

This means:

- There is no risk of overwriting or conflicting with a production pipeline.
- The imported patterns and examples are free to serve as the *first* reference for whoever implements the real deployment.
- All imported material should still be placed under isolated paths (`docs/`, `examples/`, `reference/`) so that it does not become the de-facto deployment artefact by accident.

---

## Current Cloud Run Usage

**None detected.**

---

## Implied Gaps

Because the repository is empty, the following gaps exist that Cloud Run integration planning must address when `ctm-v1` is developed:

1. **Containerisation strategy** — No Dockerfile or buildpack configuration exists. One must be authored to match the application's runtime and language.
2. **Image registry** — No Artifact Registry repository or GCR path is defined. A project ID and region must be chosen.
3. **Authentication / identity** — No Workload Identity Federation pool, service account, or credential storage is set up.
4. **CI/CD platform** — Whether to use GitHub Actions, Cloud Build, or another pipeline tool is not yet decided.
5. **Environment strategy** — No `develop`, `staging`, or `production` environment targets are defined.
6. **Secrets management** — No Secret Manager bindings exist.
7. **Monitoring / logging** — No Cloud Logging or Cloud Monitoring integration is defined.
8. **Cloud Run type** — It is not yet decided whether `ctm-v1` will use Cloud Run Services (HTTP, long-running) or Cloud Run Jobs (batch / completion-based).

---


