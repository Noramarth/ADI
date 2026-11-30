#!/usr/bin/env bash
# ADI P0 non-destructive host preflight. No downloads, no elevated privileges, no AI calls.
set -Eeuo pipefail
cd "${1:-$HOME/projects/adi}"
printf 'ADI P0 HOST PREFLIGHT\n'
printf 'timestamp_utc: '; date -u +%Y-%m-%dT%H:%M:%SZ
printf 'kernel: '; uname -r
printf 'architecture: '; uname -m
printf 'uid: '; id -u
printf 'repo: '; pwd -P
printf 'filesystem: '; stat -f -c '%T' .
if command -v findmnt >/dev/null 2>&1; then findmnt -T . -o TARGET,SOURCE,FSTYPE,OPTIONS -n; fi
if command -v git >/dev/null 2>&1; then
  printf 'git: '; git --version
  printf 'repo_detected: '; git rev-parse --show-toplevel 2>/dev/null || echo no
  printf 'git_identity_configured: '
  if [[ -n "$(git config --local user.name || true)" && -n "$(git config --local user.email || true)" ]];then echo yes;else echo no;fi
fi
for x in python3 go bazel podman bwrap codex; do
  if command -v "$x" >/dev/null 2>&1;then printf '%s: ' "$x"; command -v "$x";else printf '%s: MISSING\n' "$x";fi
done
if command -v aa-status >/dev/null 2>&1;then
  printf 'apparmor_status: '; aa-status --enabled >/dev/null 2>&1 && echo enabled || echo unknown_or_disabled
fi
if command -v unshare >/dev/null 2>&1;then
  printf 'user_namespace_test: '
  if unshare -Ur true >/dev/null 2>&1;then echo available_for_simple_probe;else echo refused_or_unavailable;fi
fi
printf 'financial_provider_side_credit_block: UNVERIFIED (no AI call made)\n'
printf 'codex_acp_live_turn_proof: UNVERIFIED (no AI call made)\n'
printf 'sandbox_nested_proof: UNVERIFIED (requires separate controlled W014 testing)\n'
printf 'project_real_admission: NOT_AUTHORIZED\n'
printf 'P0 host observational preflight complete; not a security certification.\n'
