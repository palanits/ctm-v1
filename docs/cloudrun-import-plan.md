# Cloud Run Import Plan — `ctm-v1`

> **Assessment Date:** 2026-04-08
> **Status:** Finalized
> **Repository:** `ctm-v1` — https://github.com/palanits/ctm-v1

This document outlines the strategy for safely consolidating Cloud Run deployment examples and patterns into the `ctm-v1` repository.

---

## 1. Current State of ctm-v1
As documented in [cloudrun-current-state.md](file:///c:/Develop/ctm-v1/docs/cloudrun-current-state.md), `ctm-v1` is currently a greenfield repository.
- **How it deploys:** No current deployment mechanism exists.
- **Relevant files:** None (repository is empty).
- **Gaps:** Needs Dockerfiles, CI/CD workflows, service manifests, and environment-specific configurations.

## 2. Internet Sources Reviewed
A thorough review of the following upstream sources was conducted (see [cloudrun-upstream-sources.md](file:///c:/Develop/ctm-v1/docs/cloudrun-upstream-sources.md) for full analysis):
- **Google Cloud Run Samples:** `GoogleCloudPlatform/cloud-run-samples`
- **Google GitHub Action for Cloud Run:** `google-github-actions/deploy-cloudrun`
- **Google Cloud Run Jobs Demos:** `GoogleCloudPlatform/jobs-demos`
- **Community Cloud Run Resources:** `saiyam1814/awesome-cloudrun` (Reference only)
- **Reference Article:** "Deploy to Cloud Run with GitHub Actions" (Google Cloud Blog)

## 3. Can These Examples Be Brought Into One Repository?
**Yes, with constraints.**
The repository can safely house these examples as long as they are strictly isolated from future application code. By placing them under `examples/cloudrun/` and `reference/cloudrun/`, we avoid accidental production coupling while providing high-value templates for developers.

## 4. Best Integration Model
**Mixed Model (Preferred):**
- **Reimplementation of patterns:** For core infrastructure (GitHub Actions workflows, `service.yaml` manifests), we will reimplement them as annotated templates to ensure they follow `ctm-v1` naming conventions and security standards.
- **Isolated example imports:** For minimal "smoke test" containers (like `helloworld-shell`), we will import them as small, isolated examples for validation purposes.

## 5. Recommended Examples To Keep
The following patterns are worth retaining in `ctm-v1`:
- **Dockerfile pattern:** Minimal shell-based server from `helloworld-shell`.
- **GitHub Actions deployment workflow:** Reimplemented pattern using Workload Identity Federation (@v3 actions).
- **Cloud Run YAML pattern:** Declarative `service.yaml` with sidecar and traffic splitting examples.
- **Cloud Run Jobs example:** Minimal batch job pattern from `jobs-shell`.
- **Secrets/Config pattern:** Annotated examples of Secret Manager integration within `service.yaml`.

## 6. Rejected Examples
The following types of examples were rejected:
- **Environment-specific demos:** Examples requiring pre-configured GCS buckets, Document AI APIs, or specific VPCs (e.g., `invoice-processing-pipeline`).
- **Heavy Language Samples:** Bulk imports of Java, C++, or Ruby samples that don't match the projected `ctm-v1` stack (to avoid repo bloat).
- **Stale/Community Lists:** The `awesome-cloudrun` repo was rejected due to age and lack of maintenance.

## 7. Risks
- **Licensing:** Ensure all imported files retain Apache 2.0 headers.
- **Stale Samples:** Upstream examples may age; we must favor reimplementing the *pattern* over vendoring the *code*.
- **Conflicting Conventions:** Placeholder variable names in templates must be clear to avoid accidental misconfiguration.
- **Dependency Drift:** Reimplemented templates will minimize external dependencies to reduce maintenance overhead.
- **Accidental Production Coupling:** All examples must be clearly marked as "FOR REFERENCE ONLY".

## 8. Exact Files Created or Changed
- `docs/cloudrun-current-state.md` (Created)
- `docs/cloudrun-upstream-sources.md` (Created)
- `docs/cloudrun-import-plan.md` (Current file)

*Note: Subsequent steps will create directories under `examples/cloudrun/`.*

## 9. Final Recommendation
`ctm-v1` should contain **adapted deployment templates and a small number of isolated reference examples**. 

Strictly avoiding a "separate reference repo" is better for the initial development phase of `ctm-v1`, as it keeps the "how-to-deploy" knowledge immediately accessible to the developers who will be building the core application.
