# Cloud Run Recommended Structure — `ctm-v1`

> **Assessment Date:** 2026-04-08
> **Status:** Proposal

To keep `ctm-v1` clean while providing useful Cloud Run patterns, the following folder structure is recommended for the integration phase.

---

## Folder Hierarchy

```text
ctm-v1/
├── docs/                             # Project documentation
│   ├── cloudrun-current-state.md      # Baseline deployment audit
│   ├── cloudrun-upstream-sources.md   # Analysis of external repos
│   ├── cloudrun-import-plan.md        # Synthesis and strategy
│   └── cloudrun-recommended-structure.md # [Current File]
├── examples/
│   └── cloudrun/                     # Isolated Cloud Run samples
│       ├── helloworld-service/       # Minimal Service (Option B: Import)
│       │   ├── Dockerfile
│       │   ├── server.sh
│       │   └── README.md
│       ├── helloworld-job/           # Minimal Job (Option B: Import)
│       │   ├── Dockerfile
│       │   ├── script.sh
│       │   └── README.md
│       └── README.md                 # Index of examples
└── reference/
    └── cloudrun/                     # adapted templates (Option A: Reimplemented)
        ├── github-actions/           # Deployment workflow templates
        │   └── deploy.yml
        └── manifests/                # Kubernetes-style YAML templates
            └── service.yaml          # Service with sidecars and secrets
```

---

## Path Definitions

### `docs/`
Contains the "paper trail" for the integration. These files explain the *why* behind the structure and choice of examples.

### `examples/cloudrun/`
Contains fully isolated, working examples.
- They **must not** be part of the root project's build process.
- Each must contain its own `README.md` identifying the upstream source and license.
- They serve as "smoke tests" for the deployment environment.

### `reference/cloudrun/`
Contains adapted templates designed for copy-pasting into the real application folders when ready.
- **`github-actions/`**: Highly annotated `.yml` files showing the Google-recommended Auth and Deploy steps.
- **`manifests/`**: Standard `service.yaml` templates that use `envsubst` for environment variables.

---

## Integration Rules

1. **Isolation**: Never reference `examples/` or `reference/` paths in the production code or main app imports.
2. **Attribution**: Every file in `examples/` must contain an attribution block citing the original repository.
3. **No Secrets**: Use placeholder values (e.g., `<PROJECT_ID>`) instead of hardcoded environment values.
4. **Read-Only Intent**: These directories are meant as reference, not as a live part of the application runtime.
