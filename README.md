# OCPBUGS-114667

`e2e-v2-aws-backuprestore` fails because e2e validation still expects the
`redhat-marketplace-catalog` deployment, which was removed in
[openshift/hypershift#8958](https://github.com/openshift/hypershift/pull/8958)
(OCPBUGS-96908).

## Error

```
failed to wait for control plane workloads to be ready: context deadline exceeded
(last validation error: failed to get deployment redhat-marketplace-catalog:
deployments.apps "redhat-marketplace-catalog" not found)
```

## Root cause

Jira refers to a `requiredControlPlaneWorkloads` map. In the codebase this is
`GetControlPlaneWorkloads()` in `test/e2e/v2/internal/workload_registry.go`.
The backup/restore pre-check calls `WaitForControlPlaneDeploymentsReadiness()`,
which iterates that list and `Get`s each deployment.

PR #8958 removed the catalog from control planes but only added a `MaxVersion`
gate. The deployment is gone on all tested branches, so the health check still
fails.

## Fix

Remove `redhat-marketplace-catalog` from:

- `test/e2e/v2/internal/workload_registry.go` (workload registry)
- `test/e2e/v2/tests/control_plane_workloads_test.go` (crash tolerations)
- `test/e2e/util/util.go` (legacy crash tolerations and label map)
- `test/e2e/util/options.go` (e2e resource override annotations)

## Layout

```
fix/                             # patched file copies
patches/                         # unified diff to apply upstream
reproduction/                    # failure description
scripts/apply-fix.sh             # apply patch to a hypershift checkout
```

## Apply to hypershift

```bash
git clone https://github.com/openshift/hypershift.git
cd hypershift
../OCPBUGS-114667/scripts/apply-fix.sh .
```

## Upstream

- Jira: [OCPBUGS-114667](https://redhat.atlassian.net/browse/OCPBUGS-114667)
- Related: [OCPBUGS-96908](https://redhat.atlassian.net/browse/OCPBUGS-96908), [#8958](https://github.com/openshift/hypershift/pull/8958)
- Target repo: `openshift/hypershift`
