# Reproduction

The `e2e-v2-aws-backuprestore` CI job runs HyperShift backup/restore e2e tests.
During the pre-backup health check, `validatePreBackupControlPlane()` calls
`WaitForControlPlaneDeploymentsReadiness()`.

With `redhat-marketplace-catalog` still listed in `GetControlPlaneWorkloads()`,
the validator tries to fetch a deployment that no longer exists after #8958 and
retries until timeout (15 minutes).

Affected branches (per Jira): main, release-4.22, release-4.23, release-5.0,
release-5.1.
