# ADI P0 / W002.7 — Critical hotfix source-diff bundle

**Status: STATIC EVIDENCE ONLY. No semantic dispositions certified.**
Research PIN: `6dce31bbb68e31a95482815050a0ace951be47ce`  
Stable PIN: `4f698fe2a7eefae49e545c5e38189f1b63fb9b39`  
Cases: **10**, out of 172 branch-only commits.

## What this bundle contains

- The **complete stable fix commit patch** for each case (not only a grep match).
- Source and test files from **both exact Git tips**, where present.
- A JSON manifest with original Git blob IDs, file presence and SHA-256 hashes.
- Case metadata from W002.6, including test candidates and mainline leads.

A file with different content is not necessarily missing the fix. A matching test name
does not prove that the regression currently passes. Human semantic review, isolated
execution of targeted regressions, and independent acceptance remain required.

## Priority cases

### ACP_CLOSED_PIPE

- Stable-only fix: `b54ed0394dac6dcca163190d026e971603a1aca8`
- Subject: fix(acp): treat os.ErrClosed as an agent-exit pipe write error (#6540)
- Priority / patch identity: `HIGH` / `NO_PATCH_EQUIVALENT`
- Research mainline leads: 1
- Regression candidate paths: 1
- Full fix patch in ZIP: `stable-fix-patches/ACP_CLOSED_PIPE__b54ed0394dac.patch`
- Selected source/test pairs: 2
- **Disposition: NOT_REVIEWED**

### CLAUDE_APPROVAL_GUARD

- Stable-only fix: `3c7d79d1f4dd5bf769b4c01694b12609736145e8`
- Subject: fix(session): never type into a pending Claude permission prompt; answer approvals by label (#6832)
- Priority / patch identity: `HIGH` / `NO_PATCH_EQUIVALENT`
- Research mainline leads: 2
- Regression candidate paths: 12
- Full fix patch in ZIP: `stable-fix-patches/CLAUDE_APPROVAL_GUARD__3c7d79d1f4dd.patch`
- Selected source/test pairs: 3
- **Disposition: NOT_REVIEWED**

### SECRET_TMUX_ARGV

- Stable-only fix: `750ee90205f0496907cd4804ded06d868193d1bf`
- Subject: fix(runtime): keep secret SetMeta values out of tmux argv (#6537) (#6650)
- Priority / patch identity: `HIGH` / `NO_PATCH_EQUIVALENT`
- Research mainline leads: 1
- Regression candidate paths: 4
- Full fix patch in ZIP: `stable-fix-patches/SECRET_TMUX_ARGV__750ee90205f0.patch`
- Selected source/test pairs: 4
- **Disposition: NOT_REVIEWED**

### BEADS_CAS_AND_ROUTE_FENCE

- Stable-only fix: `0f135623e60416bf555d3d5ed0f4803c92889536`
- Subject: fix(beads): CAS the native metadata merge; route recovery skips fenced steps and CASes gc.routed_to (#6233) (#6589)
- Priority / patch identity: `HIGH` / `NO_PATCH_EQUIVALENT`
- Research mainline leads: 1
- Regression candidate paths: 7
- Full fix patch in ZIP: `stable-fix-patches/BEADS_CAS_AND_ROUTE_FENCE__0f135623e604.patch`
- Selected source/test pairs: 6
- **Disposition: NOT_REVIEWED**

### ACP_STARTUP_OWNERSHIP

- Stable-only fix: `fa6751337f6e53cefc184db08fd803a57d4e6754`
- Subject: fix(session): fence ACP startup ownership and pending-create rollback (#6114)
- Priority / patch identity: `HIGH` / `NO_PATCH_EQUIVALENT`
- Research mainline leads: 1
- Regression candidate paths: 5
- Full fix patch in ZIP: `stable-fix-patches/ACP_STARTUP_OWNERSHIP__fa6751337f6e.patch`
- Selected source/test pairs: 3
- **Disposition: NOT_REVIEWED**

### SESSION_KILL_INTENT

- Stable-only fix: `7ca3e4f8a34b2653b2c6317478ad9c7df65e1cf1`
- Subject: fix(session): record gc session kill's intent before stopping the runtime (#6749) (#6762)
- Priority / patch identity: `HIGH` / `NO_PATCH_EQUIVALENT`
- Research mainline leads: 1
- Regression candidate paths: 5
- Full fix patch in ZIP: `stable-fix-patches/SESSION_KILL_INTENT__7ca3e4f8a34b.patch`
- Selected source/test pairs: 4
- **Disposition: NOT_REVIEWED**

### DOLT_ORPHAN_FAIL_CLOSED

- Stable-only fix: `cd5a45acc3a80a2ade483131a24ca8fa1b3b87bb`
- Subject: fix(doltorphan): never delete a live Dolt data dir when lsof times out (backport #7138) (#7507)
- Priority / patch identity: `LOW` / `NO_PATCH_EQUIVALENT`
- Research mainline leads: 1
- Regression candidate paths: 1
- Full fix patch in ZIP: `stable-fix-patches/DOLT_ORPHAN_FAIL_CLOSED__cd5a45acc3a8.patch`
- Selected source/test pairs: 2
- **Disposition: NOT_REVIEWED**

### CVE_FSSPEC_AND_GO

- Stable-only fix: `4cf6497abb548956689b0beefd7a32a560e3c388`
- Subject: fix(security): backport fsspec CVE-2026-104851 and Go 1.26.9 / x/net v0.60.0 to hotfix/1.5.1 (#7388, #7387) (#7511)
- Priority / patch identity: `HIGH` / `NO_PATCH_EQUIVALENT`
- Research mainline leads: 2
- Regression candidate paths: 1
- Full fix patch in ZIP: `stable-fix-patches/CVE_FSSPEC_AND_GO__4cf6497abb54.patch`
- Selected source/test pairs: 3
- **Disposition: NOT_REVIEWED**

### CVE_XNET_NESTED_TOOLS

- Stable-only fix: `c61ed85c1dca231a8715c1d556893550917bd157`
- Subject: fix(security): backport #7579 x/net v0.60.0 for rebuilt gh, dolt and bd to hotfix/1.5.1 (#7621)
- Priority / patch identity: `HIGH` / `NO_PATCH_EQUIVALENT`
- Research mainline leads: 1
- Regression candidate paths: 1
- Full fix patch in ZIP: `stable-fix-patches/CVE_XNET_NESTED_TOOLS__c61ed85c1dca.patch`
- Selected source/test pairs: 3
- **Disposition: NOT_REVIEWED**

### OTEL_ADVISORY

- Stable-only fix: `2affbf30c6bb2dbe8b2453190824669922605979`
- Subject: fix(deps): bump otel log modules to v0.21.0 for GO-2026-6615 (#7056)
- Priority / patch identity: `HIGH` / `NO_PATCH_EQUIVALENT`
- Research mainline leads: 1
- Regression candidate paths: 2
- Full fix patch in ZIP: `stable-fix-patches/OTEL_ADVISORY__2affbf30c6bb.patch`
- Selected source/test pairs: 3
- **Disposition: NOT_REVIEWED**

## Next review gate

First inspect the full stable patch and research source/test content for each case.
Record behavioral invariants and potential deltas with exact source line/function references.
Keep each result `NOT_REVIEWED` until independent regression evidence exists.
Do not treat a version number alone as a vulnerability assessment, particularly for
nested tool images and Python dependencies.

**P0 OPEN. NO BASELINE FREEZE. NO P1 AUTHORIZATION.**
