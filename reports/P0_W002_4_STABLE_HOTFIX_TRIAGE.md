# ADI P0 / W002.4 — Stable-branch hotfix triage

Status: **EVIDENCE ONLY — NOT A BASELINE FREEZE / P1 AUTHORIZATION**
Generated UTC: 2026-11-28T12:46:10+00:00
Research commit: `6dce31bbb68e31a95482815050a0ace951be47ce`
Stable tag / commit: `v1.5.1` / `4f698fe2a7eefae49e545c5e38189f1b63fb9b39`
Common ancestor: `26172ff4bd299c511070013c5af82fb7a7a23593`

## Summary
- Stable-only commits, all: **172**
- Non-merge stable-only commits analyzed: **152**
- Merge commits listed separately: **20**
- Patch equivalence: 68 equivalent; 84 no identical patch-id; 0 unclassified; 20 merges.
- Priorities: HIGH=42, MEDIUM=28, MANUAL_MERGE=20, LOW=14, LOWER_REVIEW=68.

**Interpretation:** `NO_PATCH_EQUIVALENT` means no identical patch was found by `git cherry`. It does **not** prove the fix is missing: upstream may have been refactored or hand-ported. `PATCH_EQUIVALENT` suggests equivalent patch content, but does not replace regression review. Priority is a heuristic, not a security verdict.

## HIGH-priority stable-only patches

| Commit | Patch-id status | Title |
|---|---|---|
| `af584cc07ff2` | NO_PATCH_EQUIVALENT | [release-only, temporary] chore(beads): pin beads v1.3.2-rc.2 for 1.5.1 RC Gate (#7535) |
| `0b9643be7f44` | NO_PATCH_EQUIVALENT | [release-only, temporary] chore(beads): pin beads v1.3.2-rc.3 for 1.5.1 validation |
| `5cc547ede392` | NO_PATCH_EQUIVALENT | chore(beads): pin beads v1.3.1 (#6885) (#6887) |
| `e0cb0c5e4f53` | NO_PATCH_EQUIVALENT | chore(beads): pin beads v1.3.1-rc.2 (#6824) (#6829) |
| `3f3ef978ca72` | NO_PATCH_EQUIVALENT | chore(beads): pin beads v1.3.2 for gc 1.5.1 |
| `59a9adfbaeb9` | NO_PATCH_EQUIVALENT | docs(changelog): 1.5.1 security note for the Claude permission-prompt guard (#6832) |
| `b54ed0394dac` | NO_PATCH_EQUIVALENT | fix(acp): treat os.ErrClosed as an agent-exit pipe write error (#6540) |
| `a454831eedc7` | NO_PATCH_EQUIVALENT | fix(bd): ignore a stale or relative ambient BD_BIN instead of failing closed (#6550) (#6571) |
| `0f135623e604` | NO_PATCH_EQUIVALENT | fix(beads): CAS the native metadata merge; route recovery skips fenced steps and CASes gc.routed_to (#6233) (#6589) |
| `d97e6f377e83` | NO_PATCH_EQUIVALENT | fix(beads): emit bead.deleted for every deleted id, so a burned run leaves the run census (#5934) (backport #8207) (#8223) |
| `4f60dd0d78fd` | NO_PATCH_EQUIVALENT | fix(beads): give SQLiteStore and FileStore the atomic terminal close (#6745) |
| `b95d83a7efa0` | NO_PATCH_EQUIVALENT | fix(beads): keep gc-owned proxied scopes out of bd's user-level shared server (#6697) (#6705) |
| `b1624ffee11f` | NO_PATCH_EQUIVALENT | fix(beads): never re-issue SQLite bead ids (strict suffix parse, no wrap, leading floor) (#6834) |
| `a9e598adf6a4` | NO_PATCH_EQUIVALENT | fix(beads): run bd recompute-blocked once per scope after a bd upgrade (#7087) |
| `0065784e207b` | NO_PATCH_EQUIVALENT | fix(controller): count pool demand over the same legs the claim reader federates on a split city |
| `edff726d80fc` | NO_PATCH_EQUIVALENT | fix(core): give the orphan-sweep order a timeout below its 5m interval (backport #8205) (#8219) |
| `c58ab66ed26d` | NO_PATCH_EQUIVALENT | fix(core): run reaper, jsonl-export and backup through gc bd on every topology (#6751) (#6804) |
| `2affbf30c6bb` | NO_PATCH_EQUIVALENT | fix(deps): bump otel log modules to v0.21.0 for GO-2026-6615 (#7056) |
| `31009eeba23b` | NO_PATCH_EQUIVALENT | fix(dispatch): move the retry counter to gc.retry_attempt and keep gc.attempt the loop iteration (#6548) (#6605) |
| `dedbb25ad365` | NO_PATCH_EQUIVALENT | fix(dispatch): stop passing retry attempts from aborting their scope (#6534) (#6648) |
| `dd95e7fd6010` | NO_PATCH_EQUIVALENT | fix(escalate): backport #6363 to hotfix/1.5.1 (deduplicate unchanged backup and reaper incidents) (#8218) |
| `3dcfe0969e26` | NO_PATCH_EQUIVALENT | fix(orphan-sweep): avoid pipefail membership misses (#6728) |
| `17844961fdc2` | NO_PATCH_EQUIVALENT | fix(orphan-sweep): backport #7895 to hotfix/1.5.1 (protect foreign claims on shared rig stores by default) (#8230) |
| `a7c6f217d361` | NO_PATCH_EQUIVALENT | fix(pool): restore <template>-<beadID> runtime names without the vcjr9 leak (#6549) (#6570) |
| `ecbae9f9d264` | NO_PATCH_EQUIVALENT | fix(reaper): preserve durable extmsg records (#6385) (#6587) |
| `93ee08319299` | NO_PATCH_EQUIVALENT | fix(reaper): skip the session-prune backup gate when bd prune has nothing to delete (#6284) (backport #8206) (#8224) |
| `ea79917d9db2` | NO_PATCH_EQUIVALENT | fix(reconciler): honor stable pool aliases in awake, drain and reuse guards (#6766) |
| `750ee90205f0` | NO_PATCH_EQUIVALENT | fix(runtime): keep secret SetMeta values out of tmux argv (#6537) (#6650) |
| `c61ed85c1dca` | NO_PATCH_EQUIVALENT | fix(security): backport #7579 x/net v0.60.0 for rebuilt gh, dolt and bd to hotfix/1.5.1 (#7621) |
| `4cf6497abb54` | NO_PATCH_EQUIVALENT | fix(security): backport fsspec CVE-2026-104851 and Go 1.26.9 / x/net v0.60.0 to hotfix/1.5.1 (#7388, #7387) (#7511) |
| `fa6751337f6e` | NO_PATCH_EQUIVALENT | fix(session): fence ACP startup ownership and pending-create rollback (#6114) |
| `3c7d79d1f4dd` | NO_PATCH_EQUIVALENT | fix(session): never type into a pending Claude permission prompt; answer approvals by label (#6832) |
| `7ca3e4f8a34b` | NO_PATCH_EQUIVALENT | fix(session): record gc session kill's intent before stopping the runtime (#6749) (#6762) |
| `4b55f28293ce` | NO_PATCH_EQUIVALENT | fix(sessions): never drain a new pool worker that holds a live claim (rc1 slice) (#6665) (#6668) |
| `b8307276e2a9` | NO_PATCH_EQUIVALENT | fix(split-storage): backport close-gate/cascade census legs and per-id relic refusal to hotfix/1.5.1 (#7480, #7487, #7430) (#7582) |
| `877196c56a6a` | NO_PATCH_EQUIVALENT | fix(split-storage): backport post-1.5.0 split-store fixes to hotfix/1.5.1 (batch 3) (#7502) |
| `6a817dc1b823` | NO_PATCH_EQUIVALENT | fix(storage): clear the retained work-store copies after a proven migration (#7074) |
| `a7b14d4cb61a` | NO_PATCH_EQUIVALENT | fix(work): hand-backport revision-guarded release from #7384 to 1.5.1 (without #7021) (#7581) |
| `d9bc8e6385af` | NO_PATCH_EQUIVALENT | fix: gc 1.5.1 supervisor core fixes (split from #6881) (#7076) |
| `8caab8ec5ce1` | NO_PATCH_EQUIVALENT | fix: protect beads initialization during concurrent migrations (#6658) |
| `70cc5ed14203` | NO_PATCH_EQUIVALENT | revert(reconciler): remove the seat-claim (#6302) and named-seat execution (#6287) backstops (#6551) (#6595) |
| `d06ba8bafabc` | NO_PATCH_EQUIVALENT | test: harden three RC Gate flakes (events RLIMIT_FSIZE, metadata stress bound, ssh tmux socket) (#6675) (#6680) |

## Other changed patches (first 35)

| Priority | Commit | Patch-id status | Title |
|---|---|---|---|
| MEDIUM | `bae3ebb2b4f9` | NO_PATCH_EQUIVALENT | [release-only] chore(pins): re-pin bundled core pack to 2e643dc2eb after the LEGO backports |
| MEDIUM | `40404c6cfd6e` | NO_PATCH_EQUIVALENT | [release-only] chore(pins): re-pin bundled core pack to 505dcdcbce after #7498 (#7820) |
| MEDIUM | `274c1cfb70ec` | NO_PATCH_EQUIVALENT | chore(packs): [release-only] pin the bundled packs to a hotfix/1.5.1 commit |
| MEDIUM | `2a223a3dc404` | NO_PATCH_EQUIVALENT | docs: correct wisp_ttl, exec provider, Claude option_defaults, order override and API reference claims (backport #8212) (#8221) |
| MEDIUM | `82f3052d1b56` | NO_PATCH_EQUIVALENT | fix(api): /agents reports live bounded-pool workers and no provider for the control dispatcher (backport #8211) (#8216) |
| MEDIUM | `ebee7df32bb7` | NO_PATCH_EQUIVALENT | fix(api): /runs shows formula-v1 steps and /sessions?state=closed lists closed sessions (backport #8209) (#8225) |
| MEDIUM | `80189e3fc5d7` | NO_PATCH_EQUIVALENT | fix(bd): serve gc bd show --watch in proxied mode (#6681) + tutorial gc pack binding (#6676) (#6686) |
| MEDIUM | `4525e6661907` | NO_PATCH_EQUIVALENT | fix(controller): backport #7023 to hotfix/1.5.1 (drop duplicate bead.updated events only, hand-port) (#8228) |
| MEDIUM | `4ac4a815e3c4` | NO_PATCH_EQUIVALENT | fix(controller): probe each city leg for named-session partial retention |
| MEDIUM | `e3e76c30448a` | NO_PATCH_EQUIVALENT | fix(controller): state the pool-demand tick doctrine, surface plan errors, pin the relic case |
| MEDIUM | `3992f80e70cb` | NO_PATCH_EQUIVALENT | fix(deps): backport #8165 to hotfix/1.5.1 (Go 1.26.10 for GO-2026-6809, certifi 2026.10.19) (#8235) |
| MEDIUM | `be9035953691` | NO_PATCH_EQUIVALENT | fix(doctor): never start a stopped proxied store (#6817) (#6823) |
| MEDIUM | `1f03a281c29e` | NO_PATCH_EQUIVALENT | fix(execgrace): backport #7018 SIGTERM cancellation (+ #7108 execgrace test fix) to hotfix/1.5.1 (#7953) |
| MEDIUM | `bb47a7d25b2a` | NO_PATCH_EQUIVALENT | fix(identity): re-stamp ready-tier claims and recognise bead-id pool claims in sling (#6640) (#6644) |
| MEDIUM | `0efc61872c59` | NO_PATCH_EQUIVALENT | fix(orders): order history has_output reflects recorded output; a timed-out order says it timed out (backport #8208) (#8222) |
| MEDIUM | `5c9fd037c932` | NO_PATCH_EQUIVALENT | fix(packs): embedded pins at the latest releases; superseded bundled pins never fetch June content (#7070) |
| MEDIUM | `ba848d6928f8` | NO_PATCH_EQUIVALENT | fix(packs): serve gascity/roles as a bundled subpack of the gascity pack (ga-73eoo) (#7005) |
| MEDIUM | `02a37513dc37` | NO_PATCH_EQUIVALENT | fix(pool): backport #7763 to hotfix/1.5.1 (foreign <rig>/<name> claims are unobservable, not dead) (#8210) |
| MEDIUM | `58dfd3c9dfd7` | NO_PATCH_EQUIVALENT | fix(runtime): confirm the workspace-trust dialog only from a frame with the cursor on the trust row (#6547) (#6594) |
| MEDIUM | `a99f9067bdbe` | NO_PATCH_EQUIVALENT | fix(session): roll back drifted pending creates so a creating row stops holding its alias (#6744) (#6755) |
| MEDIUM | `c7228d6172eb` | NO_PATCH_EQUIVALENT | fix(sling): route a --formula root through the store that minted it on a split city (#7059) |
| MEDIUM | `1125ef0923e4` | NO_PATCH_EQUIVALENT | fix(stop): fail closed when gc stop cannot confirm every session stopped (#6764) |
| MEDIUM | `3ee35bccff24` | NO_PATCH_EQUIVALENT | fix(tmux): stop feedback-survey dismissal from submitting stray input (#7013) |
| MEDIUM | `9f28c61e6b60` | NO_PATCH_EQUIVALENT | fix(tmux): stop steady invalidation from starving StateCache into all-absent (#6800) |
| MEDIUM | `1e07a03d9ee7` | NO_PATCH_EQUIVALENT | fix(tmux): target sessions by exact name, never by prefix (#6876) |
| MEDIUM | `02c398e15b19` | NO_PATCH_EQUIVALENT | test(controller): drive the #6019 pool-demand leg tests through hotfix's buildDesiredState |
| MEDIUM | `7bf0235d277c` | NO_PATCH_EQUIVALENT | test(workflow): adapt the #6129 child-source test to hotfix/1.5.1's signature |
| MEDIUM | `39172bf7f187` | NO_PATCH_EQUIVALENT | test: rebase test-inventory baselines for the 1.5.1 pick set (mechanical) |
| MANUAL_MERGE | `58df3761a5fd` | MERGE_NOT_PATCH_CLASSIFIED | Merge #7063: hotfix/1.5.1 cherry-pick main fixes, group A |
| MANUAL_MERGE | `e847db742bbc` | MERGE_NOT_PATCH_CLASSIFIED | Merge #7064: hotfix/1.5.1 cherry-pick main fixes, group B (#6802 chain) |
| MANUAL_MERGE | `9adecd1f3d9e` | MERGE_NOT_PATCH_CLASSIFIED | Merge #7065: hotfix/1.5.1 cherry-pick #7022 events rotation loss fix (group C) |
| MANUAL_MERGE | `96f6a55dd177` | MERGE_NOT_PATCH_CLASSIFIED | Merge hotfix/1.5.1 (group A, #7063) into group B |
| MANUAL_MERGE | `d02a30605705` | MERGE_NOT_PATCH_CLASSIFIED | Merge hotfix/1.5.1 (groups A #7063 and B #7064) into group C |
| MANUAL_MERGE | `a25ce2874287` | MERGE_NOT_PATCH_CLASSIFIED | Merge pull request #6559 from gastownhall/rel15/doltkill-backport |
| MANUAL_MERGE | `2aeb4c56c87d` | MERGE_NOT_PATCH_CLASSIFIED | Merge pull request #7067 from gastownhall/rel15/sup151-backport |

Remaining **95** entries are in the TSV file.

## What must be done before W002 can close

1. Inspect every HIGH-priority, non-equivalent patch against the research implementation, including security and cross-store changes.
2. Check relevant MEDIUM-priority patches and release-only dependency pins. Record whether each fix is present, superseded, required, or not applicable; cite code and tests.
3. Confirm the research commit contains ADI primitives (ACP, workrecord, Beads, authority, journal, GUI) with exact source files.
4. Verify baseline build/tests on a disposable candidate checkout after authorization, not on the read-only research checkout.
5. Do not authorize P1 or unattended Codex solely from this report. Provider-side paid-credit restriction remains unverified.

## Method and limitations

- Only Git metadata, commit subjects, changed paths, and patch identity were inspected.
- No source code execution, build, patch application, cherry-pick, branch switch, or specification modification.
- A partial Git clone may download missing objects on demand; that only populates the research clone object store.
- Classification is deliberately conservative. All stable-only changes require a recorded disposition before final fork baseline freeze.

