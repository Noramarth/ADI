# ADI P0 / W002.3 — Gas City Baseline Analysis

Status: **EVIDENCE ONLY — NOT A BASELINE FREEZE OR P1 AUTHORIZATION**
Generated at UTC: 2026-11-28T12:27:08Z
Repository: `https://github.com/gastownhall/gascity`
Research PIN: `6dce31bbb68e31a95482815050a0ace951be47ce`
Stable tag: `v1.5.1`
Stable commit: `4f698fe2a7eefae49e545c5e38189f1b63fb9b39`
Merge-base: `26172ff4bd299c511070013c5af82fb7a7a23593`

## Divergence

| Commit range | Count |
|---|---:|
| Stable-only (`6dce31bbb68e31a95482815050a0ace951be47ce..v1.5.1`) | 172 |
| Research-only (`v1.5.1..6dce31bbb68e31a95482815050a0ace951be47ce`) | 1828 |
Ancestry: **diverged branches**, so release-only changes require separate review; no automatic assumption that research contains every stable hotfix.

## Component presence and change footprint

Counts are tracked files at each ref, and file paths changed between refs. Classification is a **proposal**, not a permission to remove code.

| Component | Merge-base files | Stable files | Research files | Changed paths | Proposed handling |
|---|---:|---:|---:|---:|---|
| `internal/git` | 15 | 15 | 16 | 6 | KEEP + HARDEN |
| `internal/worktree` | 10 | 10 | 10 | 4 | KEEP + HARDEN |
| `internal/runtime/acp` | 16 | 20 | 70 | 64 | EXTEND + HARDEN |
| `internal/beads` | 318 | 348 | 609 | 428 | KEEP + HARDEN |
| `internal/citywriteauth` | 7 | 7 | 7 | 4 | EXTEND + HARDEN |
| `internal/opjournal` | 0 | 0 | 112 | 112 | EXTEND + HARDEN |
| `internal/coordclass` | 7 | 7 | 15 | 12 | EXTEND + HARDEN |
| `internal/readywork` | 0 | 0 | 14 | 14 | EXTEND |
| `internal/dispatch` | 33 | 34 | 53 | 47 | EXTEND + HARDEN |
| `internal/convergence` | 48 | 48 | 54 | 16 | EXTEND |
| `internal/formula` | 45 | 45 | 49 | 22 | EXTEND |
| `internal/sourceworkflow` | 4 | 4 | 7 | 6 | KEEP + HARDEN |
| `internal/rollout` | 25 | 25 | 30 | 17 | HARDEN |
| `internal/api/dashboardspa/web/frontend` | 261 | 261 | 264 | 50 | EXTEND (GUI) |
| `cmd/gc` | 1292 | 1376 | 2493 | 1916 | KEEP + HARDEN (audit subcommands) |

## Selected branch-only history affecting security and runtime

### Stable-only commits on relevant paths (up to 30; review for hotfix backports)
```text
3f3ef978c chore(beads): pin beads v1.3.2 for gc 1.5.1
0b9643be7 [release-only, temporary] chore(beads): pin beads v1.3.2-rc.3 for 1.5.1 validation
4525e6661 fix(controller): backport #7023 to hotfix/1.5.1 (drop duplicate bead.updated events only, hand-port) (#8228)
dd95e7fd6 fix(escalate): backport #6363 to hotfix/1.5.1 (deduplicate unchanged backup and reaper incidents) (#8218)
17844961f fix(orphan-sweep): backport #7895 to hotfix/1.5.1 (protect foreign claims on shared rig stores by default) (#8230)
02a37513d fix(pool): backport #7763 to hotfix/1.5.1 (foreign <rig>/<name> claims are unobservable, not dead) (#8210)
0efc61872 fix(orders): order history has_output reflects recorded output; a timed-out order says it timed out (backport #8208) (#8222)
82f3052d1 fix(api): /agents reports live bounded-pool workers and no provider for the control dispatcher (backport #8211) (#8216)
ebee7df32 fix(api): /runs shows formula-v1 steps and /sessions?state=closed lists closed sessions (backport #8209) (#8225)
d97e6f377 fix(beads): emit bead.deleted for every deleted id, so a burned run leaves the run census (#5934) (backport #8207) (#8223)
3c7d79d1f fix(session): never type into a pending Claude permission prompt; answer approvals by label (#6832)
b8307276e fix(split-storage): backport close-gate/cascade census legs and per-id relic refusal to hotfix/1.5.1 (#7480, #7487, #7430) (#7582)
af584cc07 [release-only, temporary] chore(beads): pin beads v1.3.2-rc.2 for 1.5.1 RC Gate (#7535)
877196c56 fix(split-storage): backport post-1.5.0 split-store fixes to hotfix/1.5.1 (batch 3) (#7502)
a7b14d4cb fix(work): hand-backport revision-guarded release from #7384 to 1.5.1 (without #7021) (#7581)
d9bc8e638 fix: gc 1.5.1 supervisor core fixes (split from #6881) (#7076)
02c398e15 test(controller): drive the #6019 pool-demand leg tests through hotfix's buildDesiredState
e3e76c304 fix(controller): state the pool-demand tick doctrine, surface plan errors, pin the relic case
4ac4a815e fix(controller): probe each city leg for named-session partial retention
0065784e2 fix(controller): count pool demand over the same legs the claim reader federates on a split city
6a817dc1b fix(storage): clear the retained work-store copies after a proven migration (#7074)
a9e598adf fix(beads): run bd recompute-blocked once per scope after a bd upgrade (#7087)
7bf0235d2 test(workflow): adapt the #6129 child-source test to hotfix/1.5.1's signature
c7228d617 fix(sling): route a --formula root through the store that minted it on a split city (#7059)
fd973a5cf fix(bd): probe residence for unserved by-id reads so a relocated bead is never answered from the retained copy (#7066)
2acf11cd6 fix(workflow): follow ephemeral child sources in delete-source at TierBoth
244c67212 fix(workflow): read delete-source descendants and workflow-id roots at TierBoth
62bd399e4 fix(workflow): read workflow descendants at TierBoth through the live handle
21d0008f4 fix(import): resolve registry pack --version against registry releases (#7071)
5c9fd037c fix(packs): embedded pins at the latest releases; superseded bundled pins never fetch June content (#7070)
```

### Research-only commits on relevant paths (latest 30)
```text
6aee6c8c1 fix(orders): bound cooldown event fallback to 30 days (#9337)
5bece41c7 fix(sling): reject confirmed missing base refs before routing (#9278)
b366ed85d fix: reject non-string exclusion metadata in exec store (#8571)
79853e03c fix(gc): guard watchdog cleanup with process start identity (#9282)
da3ef53b0 fix(sling): store nudge shadows in the city nudges class (#9520)
74819cdc9 fix(beads): bound provider-owned health and recovery sweeps (#8314)
ebb5ae59d fix(beads): unify lifecycle write conflict handling (#9513)
44246e7f5 fix(beads): keep init locks independent of TMPDIR (#9508)
aa17d2543 fix(nudge): keep status reads from materializing named sessions (#9510)
77143ecd1 fix(session): keep fresh workers alive after anchor handoff (#9506)
1e7e600f2 fix(deps): update OpenTelemetry to v1.47.0 (#9501)
0ea6a7918 test(acceptance): measure the process floor beside gc bd (#9496)
e8aef1563 test(gc): wait for fake dolt final exec before cgroup kill (#9499)
33a7d167c fix(dispatch): read a proxied scope's control-ready fallback without --readonly (#8564)
5c755132a fix(gc): preserve named-identity claims on drain-ack (#9494)
944ef25f3 test(supervisor): prove forced shutdown with fake time (#8549)
af2429b01 test(sessions): cover drained named holders waking on routed demand (#9492)
423536c06 fix(session): reload the session snapshot after the dead-runtime corpse cleanup (#8546)
e5727ef42 fix(routing): reject continuation groups on one-shot pools (#9490)
7ec20fbe3 fix(reconciler): rank a reset-pending session by its reset commit in wake fairness (#8541)
bc5db62eb test: cover cross-store route liveness for pool work (#9467)
9ee4688a3 refactor(cli): add store-lifecycle platform seams (#9296)
a437adb9c docs(gc): clarify migration version and stale rig database comments (#9459)
d6d5784f9 fix(gc/trace): report when the trace head was last written (ga-d7yoo2) (#6508)
9285cfb3e fix(convergence): include closed wisps when deriving a loop's iteration count (#8515)
b551c44aa fix(beads): preserve exact native ID listings before limits (#8481)
7cd8af7a1 fix(gc): emit an event when fresh sessions are reassigned (#9457)
572f981c6 test(gc): tolerate scheduling spikes in the drift latency budget (#9452)
97c0c9b3b feat(analyze): add work-record coverage report (#9418)
5e06b5d41 fix(doctor): pin the gate-sandbox probe to the city's own Dolt endpoint (#8430)
```

## Follow-up obligations before choosing the fork base

1. Examine relevant stable-only patches to ensure security hotfixes are not lost when selecting the research PIN.
2. Confirm the research PIN contains the implementation primitives ADI requires and document their exact files/versions.
3. Run a reproducible offline/local baseline build and test matrix on a separate candidate checkout only after authorization and prerequisites.
4. Complete W001-W005, including normative T015 reconciliation, real host preflight evidence, and contract-to-gate traceability.
5. Do not start Codex unattended or consume paid AI credits. Never operate on Entyra or other real projects during this stage.

## Interpretation

The research PIN remains the **primary candidate**, because the inspected ADI core mechanisms are present there. This report does **not** certify it as the implementation baseline: branch divergence, security backports, build/test feasibility, and trust gates remain open.
