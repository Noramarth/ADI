# ADI P0 / W002.5 — Stable Hotfix Source-Evidence Inventory

**EVIDENCE ONLY / no baseline freeze / no P1 authorization.**

Compares Git blob identities of relevant paths and searches possible original mainline fixes. Neither exact content matches nor issue-reference matches prove semantic equivalence.

- Stable-only commits: **172**.
- PATCH_EQUIVALENT: **68**; NO_PATCH_EQUIVALENT: **84**; merge commits: **20**.
- HIGH: **42**; MEDIUM: **28**; LOW: **14**.
- Priority labels are from W002.4 heuristics; temporary dependency pins may have HIGH labels.
- Source content was NOT executed; source Git trees and history were read.
- Research checkout should remain detached and clean.

## Security, persistence and authority leads

These are titles that deserve manual semantic review first; no fix status has been certified.

| Stable commit | Priority | Different code blobs | Original-mainline search leads | Title |
|---|---|---:|---|---|
| `0f135623e604` | HIGH | 11 | 0262c0829b | fix(beads): CAS the native metadata merge; route recovery skips fenced steps and CASes gc.routed_to (#6233) (#6589) |
| `3c7d79d1f4dd` | HIGH | 28 | 278e904b9c, 5cf1f45804 | fix(session): never type into a pending Claude permission prompt; answer approvals by label (#6832) |
| `4cf6497abb54` | HIGH | 4 | a070dc3586, 6127254ac9 | fix(security): backport fsspec CVE-2026-104851 and Go 1.26.9 / x/net v0.60.0 to hotfix/1.5.1 (#7388, #7387) (#7511) |
| `4f60dd0d78fd` | HIGH | 12 | f99ab5fc42 | fix(beads): give SQLiteStore and FileStore the atomic terminal close (#6745) |
| `59a9adfbaeb9` | HIGH | 0 | 278e904b9c, 5cf1f45804 | docs(changelog): 1.5.1 security note for the Claude permission-prompt guard (#6832) |
| `6a817dc1b823` | HIGH | 23 | fb07612858 | fix(storage): clear the retained work-store copies after a proven migration (#7074) |
| `750ee90205f0` | HIGH | 6 | cdf5a0fff4 | fix(runtime): keep secret SetMeta values out of tmux argv (#6537) (#6650) |
| `877196c56a6a` | HIGH | 46 | none identified | fix(split-storage): backport post-1.5.0 split-store fixes to hotfix/1.5.1 (batch 3) (#7502) |
| `8caab8ec5ce1` | HIGH | 2 | 863c89b0e8 | fix: protect beads initialization during concurrent migrations (#6658) |
| `93ee08319299` | HIGH | 1 | aaaff91d5d | fix(reaper): skip the session-prune backup gate when bd prune has nothing to delete (#6284) (backport #8206) (#8224) |
| `b54ed0394dac` | HIGH | 2 | af2b084ff0 | fix(acp): treat os.ErrClosed as an agent-exit pipe write error (#6540) |
| `b8307276e2a9` | HIGH | 33 | d57f949728, 60d6f0f850, 4b8c923434 | fix(split-storage): backport close-gate/cascade census legs and per-id relic refusal to hotfix/1.5.1 (#7480, #7487, #7430) (#7582) |
| `c58ab66ed26d` | HIGH | 35 | cdde41abc9 | fix(core): run reaper, jsonl-export and backup through gc bd on every topology (#6751) (#6804) |
| `c61ed85c1dca` | HIGH | 3 | 01286f8a43 | fix(security): backport #7579 x/net v0.60.0 for rebuilt gh, dolt and bd to hotfix/1.5.1 (#7621) |
| `dd95e7fd6010` | HIGH | 6 | 2796da2919 | fix(escalate): backport #6363 to hotfix/1.5.1 (deduplicate unchanged backup and reaper incidents) (#8218) |
| `fa6751337f6e` | HIGH | 16 | 81363b907f | fix(session): fence ACP startup ownership and pending-create rollback (#6114) |
| `1f03a281c29e` | MEDIUM | 7 | 968e8754b7, 37aa5a424a | fix(execgrace): backport #7018 SIGTERM cancellation (+ #7108 execgrace test fix) to hotfix/1.5.1 (#7953) |

## Every HIGH/MEDIUM non-equivalent patch

| Priority | Stable commit | Relevant paths | Exact blobs | Different blobs | Only stable | Mainline lead | Title |
|---|---|---:|---:|---:|---:|---|---|
| HIGH | `0065784e207b` | 4 | 0 | 4 | 0 | none | fix(controller): count pool demand over the same legs the claim reader federates on a split city |
| HIGH | `0b9643be7f44` | 18 | 0 | 18 | 0 | none | [release-only, temporary] chore(beads): pin beads v1.3.2-rc.3 for 1.5.1 validation |
| HIGH | `0f135623e604` | 14 | 2 | 11 | 1 | 0262c0829b | fix(beads): CAS the native metadata merge; route recovery skips fenced steps and CASes gc.routed_to (#6233) (#6589) |
| HIGH | `17844961fdc2` | 16 | 2 | 14 | 0 | 81928b7a92 | fix(orphan-sweep): backport #7895 to hotfix/1.5.1 (protect foreign claims on shared rig stores by default) (#8230) |
| HIGH | `2affbf30c6bb` | 6 | 0 | 6 | 0 | 58b61ecd58 | fix(deps): bump otel log modules to v0.21.0 for GO-2026-6615 (#7056) |
| HIGH | `31009eeba23b` | 23 | 8 | 15 | 0 | a630b39dbd | fix(dispatch): move the retry counter to gc.retry_attempt and keep gc.attempt the loop iteration (#6548) (#6605) |
| HIGH | `3c7d79d1f4dd` | 28 | 0 | 28 | 0 | 278e904b9c, 5cf1f45804 | fix(session): never type into a pending Claude permission prompt; answer approvals by label (#6832) |
| HIGH | `3dcfe0969e26` | 1 | 0 | 1 | 0 | f9efab9100 | fix(orphan-sweep): avoid pipefail membership misses (#6728) |
| HIGH | `3f3ef978ca72` | 18 | 0 | 18 | 0 | none | chore(beads): pin beads v1.3.2 for gc 1.5.1 |
| HIGH | `4b55f28293ce` | 10 | 0 | 10 | 0 | 77844c68b4 | fix(sessions): never drain a new pool worker that holds a live claim (rc1 slice) (#6665) (#6668) |
| HIGH | `4cf6497abb54` | 4 | 0 | 4 | 0 | a070dc3586, 6127254ac9 | fix(security): backport fsspec CVE-2026-104851 and Go 1.26.9 / x/net v0.60.0 to hotfix/1.5.1 (#7388, #7387) (#7511) |
| HIGH | `4f60dd0d78fd` | 15 | 3 | 12 | 0 | f99ab5fc42 | fix(beads): give SQLiteStore and FileStore the atomic terminal close (#6745) |
| HIGH | `59a9adfbaeb9` | 0 | 0 | 0 | 0 | 278e904b9c, 5cf1f45804 | docs(changelog): 1.5.1 security note for the Claude permission-prompt guard (#6832) |
| HIGH | `5cc547ede392` | 17 | 0 | 17 | 0 | 8870d710c0 | chore(beads): pin beads v1.3.1 (#6885) (#6887) |
| HIGH | `6a817dc1b823` | 25 | 2 | 23 | 0 | fb07612858 | fix(storage): clear the retained work-store copies after a proven migration (#7074) |
| HIGH | `70cc5ed14203` | 13 | 1 | 10 | 0 | 386211397c, 82d2734249 | revert(reconciler): remove the seat-claim (#6302) and named-seat execution (#6287) backstops (#6551) (#6595) |
| HIGH | `750ee90205f0` | 7 | 1 | 6 | 0 | cdf5a0fff4 | fix(runtime): keep secret SetMeta values out of tmux argv (#6537) (#6650) |
| HIGH | `7ca3e4f8a34b` | 16 | 0 | 15 | 1 | 5a10c58da6 | fix(session): record gc session kill's intent before stopping the runtime (#6749) (#6762) |
| HIGH | `877196c56a6a` | 48 | 2 | 46 | 0 | none | fix(split-storage): backport post-1.5.0 split-store fixes to hotfix/1.5.1 (batch 3) (#7502) |
| HIGH | `8caab8ec5ce1` | 2 | 0 | 2 | 0 | 863c89b0e8 | fix: protect beads initialization during concurrent migrations (#6658) |
| HIGH | `93ee08319299` | 1 | 0 | 1 | 0 | aaaff91d5d | fix(reaper): skip the session-prune backup gate when bd prune has nothing to delete (#6284) (backport #8206) (#8224) |
| HIGH | `a454831eedc7` | 4 | 0 | 4 | 0 | 13be50abb0 | fix(bd): ignore a stale or relative ambient BD_BIN instead of failing closed (#6550) (#6571) |
| HIGH | `a7b14d4cb61a` | 6 | 0 | 6 | 0 | 5139b90c34, 042193bad6 | fix(work): hand-backport revision-guarded release from #7384 to 1.5.1 (without #7021) (#7581) |
| HIGH | `a7c6f217d361` | 19 | 3 | 16 | 0 | f9b8b2ebf0 | fix(pool): restore <template>-<beadID> runtime names without the vcjr9 leak (#6549) (#6570) |
| HIGH | `a9e598adf6a4` | 17 | 4 | 13 | 0 | bf395c1fe4 | fix(beads): run bd recompute-blocked once per scope after a bd upgrade (#7087) |
| HIGH | `af584cc07ff2` | 19 | 0 | 19 | 0 | none | [release-only, temporary] chore(beads): pin beads v1.3.2-rc.2 for 1.5.1 RC Gate (#7535) |
| HIGH | `b1624ffee11f` | 21 | 11 | 10 | 0 | e244b16f3a | fix(beads): never re-issue SQLite bead ids (strict suffix parse, no wrap, leading floor) (#6834) |
| HIGH | `b54ed0394dac` | 3 | 1 | 2 | 0 | af2b084ff0 | fix(acp): treat os.ErrClosed as an agent-exit pipe write error (#6540) |
| HIGH | `b8307276e2a9` | 37 | 2 | 33 | 2 | d57f949728, 60d6f0f850 | fix(split-storage): backport close-gate/cascade census legs and per-id relic refusal to hotfix/1.5.1 (#7480, #7487, #7430) (#7582) |
| HIGH | `b95d83a7efa0` | 20 | 5 | 15 | 0 | f8d656f5d2 | fix(beads): keep gc-owned proxied scopes out of bd's user-level shared server (#6697) (#6705) |
| HIGH | `c58ab66ed26d` | 54 | 13 | 35 | 0 | cdde41abc9 | fix(core): run reaper, jsonl-export and backup through gc bd on every topology (#6751) (#6804) |
| HIGH | `c61ed85c1dca` | 3 | 0 | 3 | 0 | 01286f8a43 | fix(security): backport #7579 x/net v0.60.0 for rebuilt gh, dolt and bd to hotfix/1.5.1 (#7621) |
| HIGH | `d06ba8bafabc` | 5 | 1 | 4 | 0 | 70546c6b10 | test: harden three RC Gate flakes (events RLIMIT_FSIZE, metadata stress bound, ssh tmux socket) (#6675) (#6680) |
| HIGH | `d97e6f377e83` | 7 | 1 | 6 | 0 | feeb330029 | fix(beads): emit bead.deleted for every deleted id, so a burned run leaves the run census (#5934) (backport #8207) (#8223) |
| HIGH | `d9bc8e6385af` | 120 | 28 | 91 | 1 | f176ae42f5, 9d1f0159f3 | fix: gc 1.5.1 supervisor core fixes (split from #6881) (#7076) |
| HIGH | `dd95e7fd6010` | 8 | 2 | 6 | 0 | 2796da2919 | fix(escalate): backport #6363 to hotfix/1.5.1 (deduplicate unchanged backup and reaper incidents) (#8218) |
| HIGH | `dedbb25ad365` | 4 | 0 | 4 | 0 | 792305a916, 44aabe04a5 | fix(dispatch): stop passing retry attempts from aborting their scope (#6534) (#6648) |
| HIGH | `e0cb0c5e4f53` | 23 | 3 | 20 | 0 | 0b94547bef | chore(beads): pin beads v1.3.1-rc.2 (#6824) (#6829) |
| HIGH | `ea79917d9db2` | 12 | 0 | 12 | 0 | eb4c8d7db0 | fix(reconciler): honor stable pool aliases in awake, drain and reuse guards (#6766) |
| HIGH | `ecbae9f9d264` | 3 | 0 | 3 | 0 | c660bc2bcd | fix(reaper): preserve durable extmsg records (#6385) (#6587) |
| HIGH | `edff726d80fc` | 2 | 0 | 2 | 0 | 0297e3d17c | fix(core): give the orphan-sweep order a timeout below its 5m interval (backport #8205) (#8219) |
| HIGH | `fa6751337f6e` | 16 | 0 | 16 | 0 | 81363b907f | fix(session): fence ACP startup ownership and pending-create rollback (#6114) |
| MEDIUM | `02a37513dc37` | 6 | 0 | 6 | 0 | 7edc2b5661 | fix(pool): backport #7763 to hotfix/1.5.1 (foreign <rig>/<name> claims are unobservable, not dead) (#8210) |
| MEDIUM | `02c398e15b19` | 1 | 0 | 1 | 0 | none | test(controller): drive the #6019 pool-demand leg tests through hotfix's buildDesiredState |
| MEDIUM | `0efc61872c59` | 6 | 0 | 6 | 0 | 2230eea0a2 | fix(orders): order history has_output reflects recorded output; a timed-out order says it timed out (backport #8208) (#8222) |
| MEDIUM | `1125ef0923e4` | 4 | 0 | 4 | 0 | 82fb15a653 | fix(stop): fail closed when gc stop cannot confirm every session stopped (#6764) |
| MEDIUM | `1e07a03d9ee7` | 14 | 1 | 13 | 0 | 83df7b8ae1 | fix(tmux): target sessions by exact name, never by prefix (#6876) |
| MEDIUM | `1f03a281c29e` | 11 | 3 | 7 | 1 | 968e8754b7, 37aa5a424a | fix(execgrace): backport #7018 SIGTERM cancellation (+ #7108 execgrace test fix) to hotfix/1.5.1 (#7953) |
| MEDIUM | `274c1cfb70ec` | 1 | 0 | 1 | 0 | none | chore(packs): [release-only] pin the bundled packs to a hotfix/1.5.1 commit |
| MEDIUM | `2a223a3dc404` | 2 | 0 | 2 | 0 | ca17c379f6 | docs: correct wisp_ttl, exec provider, Claude option_defaults, order override and API reference claims (backport #8212) (#8221) |
| MEDIUM | `39172bf7f187` | 3 | 0 | 3 | 0 | none | test: rebase test-inventory baselines for the 1.5.1 pick set (mechanical) |
| MEDIUM | `3992f80e70cb` | 3 | 0 | 3 | 0 | b941bd330f | fix(deps): backport #8165 to hotfix/1.5.1 (Go 1.26.10 for GO-2026-6809, certifi 2026.10.19) (#8235) |
| MEDIUM | `3ee35bccff24` | 5 | 0 | 5 | 0 | 248c0c0bc1 | fix(tmux): stop feedback-survey dismissal from submitting stray input (#7013) |
| MEDIUM | `40404c6cfd6e` | 1 | 0 | 1 | 0 | none | [release-only] chore(pins): re-pin bundled core pack to 505dcdcbce after #7498 (#7820) |
| MEDIUM | `4525e6661907` | 4 | 0 | 4 | 0 | a79c26b6c8 | fix(controller): backport #7023 to hotfix/1.5.1 (drop duplicate bead.updated events only, hand-port) (#8228) |
| MEDIUM | `4ac4a815e3c4` | 2 | 0 | 2 | 0 | none | fix(controller): probe each city leg for named-session partial retention |
| MEDIUM | `58dfd3c9dfd7` | 8 | 0 | 8 | 0 | e94c367203 | fix(runtime): confirm the workspace-trust dialog only from a frame with the cursor on the trust row (#6547) (#6594) |
| MEDIUM | `5c9fd037c932` | 21 | 1 | 20 | 0 | 529ee83c9f | fix(packs): embedded pins at the latest releases; superseded bundled pins never fetch June content (#7070) |
| MEDIUM | `7bf0235d277c` | 1 | 0 | 1 | 0 | none | test(workflow): adapt the #6129 child-source test to hotfix/1.5.1's signature |
| MEDIUM | `80189e3fc5d7` | 5 | 0 | 5 | 0 | f69622e41b, 19f258b327 | fix(bd): serve gc bd show --watch in proxied mode (#6681) + tutorial gc pack binding (#6676) (#6686) |
| MEDIUM | `82f3052d1b56` | 10 | 0 | 10 | 0 | 3dc8c58967 | fix(api): /agents reports live bounded-pool workers and no provider for the control dispatcher (backport #8211) (#8216) |
| MEDIUM | `9f28c61e6b60` | 3 | 0 | 3 | 0 | f9b624b805 | fix(tmux): stop steady invalidation from starving StateCache into all-absent (#6800) |
| MEDIUM | `a99f9067bdbe` | 10 | 1 | 9 | 0 | 9065afbd7c | fix(session): roll back drifted pending creates so a creating row stops holding its alias (#6744) (#6755) |
| MEDIUM | `ba848d6928f8` | 9 | 2 | 7 | 0 | a913e735bd | fix(packs): serve gascity/roles as a bundled subpack of the gascity pack (ga-73eoo) (#7005) |
| MEDIUM | `bae3ebb2b4f9` | 1 | 0 | 1 | 0 | none | [release-only] chore(pins): re-pin bundled core pack to 2e643dc2eb after the LEGO backports |
| MEDIUM | `bb47a7d25b2a` | 7 | 1 | 6 | 0 | 1337499b71 | fix(identity): re-stamp ready-tier claims and recognise bead-id pool claims in sling (#6640) (#6644) |
| MEDIUM | `be9035953691` | 10 | 2 | 8 | 0 | 084b3e7cc9 | fix(doctor): never start a stopped proxied store (#6817) (#6823) |
| MEDIUM | `c7228d6172eb` | 9 | 0 | 9 | 0 | 1855be42a3 | fix(sling): route a --formula root through the store that minted it on a split city (#7059) |
| MEDIUM | `e3e76c30448a` | 4 | 1 | 3 | 0 | none | fix(controller): state the pool-demand tick doctrine, surface plan errors, pin the relic case |
| MEDIUM | `ebee7df32bb7` | 10 | 2 | 8 | 0 | cff13efe0f | fix(api): /runs shows formula-v1 steps and /sessions?state=closed lists closed sessions (backport #8209) (#8225) |

## How to finish W002

1. In the review TSV, give each non-equivalent patch a **human-reviewed** disposition: `PRESENT`, `SUPERSEDED`, `REQUIRED`, `NOT_APPLICABLE`, or `UNRESOLVED`, with code and test references.
2. Prioritize security, auth, CAS/fencing, storage, backup, ACP and session lifecycle. Do not blindly cherry-pick hotfix/1.5.1 commits into the research tree.
3. Treat listed mainline commits as SEARCH LEADS ONLY; issue numbers can refer to backports or unrelated contexts.
4. Inspect merge commits separately; `git cherry` cannot classify merge effects.
5. Conduct build/tests on a separate disposable candidate only after explicit authorization.
6. Preserve zero-paid-credit gate, protected source checkout, T015 normative status and Architecture Freeze P0.

**NO BASELINE FREEZE. NO P1 AUTHORIZATION. NO CODE EXECUTION.**
