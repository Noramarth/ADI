# ADI P0 — Linux Isolation Decision

Status: PARTIALLY VERIFIED
Date: 2026-11-27

## Verified

- Host filesystem: ext4.
- Bubblewrap on host: PASS.
- Podman 4.9.3 rootless: PASS.
- Rootless UID/GID mappings: PASS.
- Podman network namespace: isolated.
- Podman root filesystem: read-only.
- Podman effective capabilities: zero.
- Podman writable workspace: PASS.
- Nested Bubblewrap mount namespace: PASS.
- Nested Bubblewrap writable workspace: PASS.

## Limitations

- Nested procfs mount: refused.
- Nested PID namespace: not demonstrated.
- Nested /etc write test: inconclusive because
  redirection to /dev/null failed.
- Codex credential isolation: not demonstrated.
- Full Codex sandbox compatibility: not demonstrated.
- Provider-side paid-credit blocking: not demonstrated.

## Architectural direction

Podman rootless is the primary worker isolation boundary.
Bubblewrap is an optional additional filesystem boundary,
subject to verified compatibility.

No privileged fallback is authorized.
No global AppArmor or seccomp relaxation is authorized.
