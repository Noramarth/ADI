# ADI P0 / W002.6 — Semantic Review Packet (Source-Level, Not Certified)

**Status: EVIDENCE ONLY. P0 remains open; no P1 authorization.**

- Research commit: `6dce31bbb68e31a95482815050a0ace951be47ce`
- Stable commit: `4f698fe2a7eefae49e545c5e38189f1b63fb9b39`
- Stable-only commits: **172**
- Focused reviews prepared: **18**

## Method and evidentiary limits

Git revision ancestry, code text, test names, source-path blob identities, and pinned module metadata were read.
An original mainline commit appearing in ancestry is **not** proof its fix survives at HEAD.
An exact regression-test blob match is **not** proof that a test has run or that all scenarios pass.
Every semantic decision remains `NOT_REVIEWED` pending source inspection, appropriate tests, and independent acceptance.

## Narrow static probes

- ACP pipe classifier mentions os.ErrClosed: **FOUND** (source-text inspection only)
- ACP closed-pipe regression test exists: **FOUND** (source-text inspection only)
- Dolt concurrent metadata regression test exists: **FOUND** (source-text inspection only)
- Fenced route recovery regression test exists: **FOUND** (source-text inspection only)
- `go.mod` Go version: `1.27.4`
- `go.mod` x/net version: `0.62.0`

## Focused source/test review cases

### 1. 0f135623e604 — fix(beads): CAS the native metadata merge; route recovery skips fenced steps and CASes gc.routed_to (#6233) (#6589)

- Stable SHA: `0f135623e60416bf555d3d5ed0f4803c92889536`
- Classification: `HIGH`, `NO_PATCH_EQUIVALENT`
- Original leads in research ancestry: **1** (`0262c0829b78`)
- Candidate regression tests at research PIN: **7**; exact content matches: **2**
- Stable-only paths: **1**
- Semantic disposition: **NOT_REVIEWED**
- Source files to inspect: `cmd/gc/route_recovery.go`, `cmd/gc/route_recovery_lane.go`, `internal/beads/native_dolt_store.go`
- Candidate test paths: `cmd/gc/route_recovery_cas_test.go`, `cmd/gc/route_recovery_fenced_test.go`, `internal/beads/native_dolt_store_close_retry_test.go`, `internal/beads/native_dolt_store_metadata_merge_integration_test.go`, `internal/beads/native_dolt_store_metadata_stress_integration_test.go`, `internal/beads/native_dolt_store_test.go`, `internal/dispatch/control_retry_test.go`
- Paths only in stable: `internal/beads/native_dolt_store_metadata_lost_update_internal_test.go`
- Found test functions (not executed):
  - `cmd/gc/route_recovery_cas_test.go:110: func TestRouteRecoveryKeepsARouteStampedAfterItsLiveRead(t *testing.T) {`
  - `cmd/gc/route_recovery_cas_test.go:199: func TestRouteRecoveryLostRaceIsNotCountedAsARestore(t *testing.T) {`
  - `cmd/gc/route_recovery_fenced_test.go:32: func TestRouteRecoveryLeavesAFencedGraphStepAlone(t *testing.T) {`
  - `internal/beads/native_dolt_store_close_retry_test.go:62: func TestNativeDoltStoreCloseRetriesSerializationConflict(t *testing.T) {`
  - `internal/beads/native_dolt_store_close_retry_test.go:91: func TestNativeDoltStoreCloseReplayShortCircuitsWhenAnotherActorClosedTheBead(t *testing.T) {`
  - `internal/beads/native_dolt_store_metadata_merge_integration_test.go:35: func TestNativeDoltStoreSetMetadataBatchKeepsAnotherSessionsUpdate(t *testing.T) {`
  - `internal/beads/native_dolt_store_metadata_merge_integration_test.go:107: func TestNativeDoltStoreSetMetadataBatchRollsBackWhenTheEventInsertFails(t *testing.T) {`
  - `internal/beads/native_dolt_store_metadata_stress_integration_test.go:55: func TestNativeDoltStoreMetadataMergeSurvivesAConcurrentUpdateLoop(t *testing.T) {`
- Required next action: read stable fix and current implementation, determine equivalence or applicable alternative, execute targeted regression tests in isolated candidate only after authorization.

### 2. fa6751337f6e — fix(session): fence ACP startup ownership and pending-create rollback (#6114)

- Stable SHA: `fa6751337f6e53cefc184db08fd803a57d4e6754`
- Classification: `HIGH`, `NO_PATCH_EQUIVALENT`
- Original leads in research ancestry: **1** (`81363b907fee`)
- Candidate regression tests at research PIN: **5**; exact content matches: **0**
- Stable-only paths: **0**
- Semantic disposition: **NOT_REVIEWED**
- Source files to inspect: `cmd/gc/build_desired_state.go`, `cmd/gc/session_lifecycle_parallel.go`, `cmd/gc/session_reconciler.go`, `cmd/gc/session_reconciler_trace_types.go`, `internal/runtime/acp/acp.go`
- Candidate test paths: `cmd/gc/session_lifecycle_parallel_test.go`, `cmd/gc/session_pending_create_fence_test.go`, `cmd/gc/session_reconciler_test.go`, `internal/runtime/acp/startup_test.go`, `internal/session/store_start_fence_test.go`
- Found test functions (not executed):
  - `cmd/gc/session_lifecycle_parallel_test.go:172: func TestSessionDemandSpawnEnv(t *testing.T) {`
  - `cmd/gc/session_lifecycle_parallel_test.go:320: func TestGatedStartProviderWaitForStartsSurvivesDelayPastOldFixedDeadline(t *testing.T) {`
  - `cmd/gc/session_pending_create_fence_test.go:42: func TestRollbackPendingCreateRejectsStaleSnapshot(t *testing.T) {`
  - `cmd/gc/session_pending_create_fence_test.go:83: func TestStartCompletionRejectsRolledBackSnapshot(t *testing.T) {`
  - `cmd/gc/session_reconciler_test.go:447: func TestReconcilerTestEnvSessionInfoHelpers(t *testing.T) {`
  - `cmd/gc/session_reconciler_test.go:493: func TestReconcileSessionBeadsHealFailureStopsSamePassEffects(t *testing.T) {`
  - `internal/runtime/acp/startup_test.go:47: func TestStartupBlockedHandshakeWrite(t *testing.T) {`
  - `internal/runtime/acp/startup_test.go:139: func TestStartupHandshakeCancellationDisarmedOnSuccess(t *testing.T) {`
- Required next action: read stable fix and current implementation, determine equivalence or applicable alternative, execute targeted regression tests in isolated candidate only after authorization.

### 3. b54ed0394dac — fix(acp): treat os.ErrClosed as an agent-exit pipe write error (#6540)

- Stable SHA: `b54ed0394dac6dcca163190d026e971603a1aca8`
- Classification: `HIGH`, `NO_PATCH_EQUIVALENT`
- Original leads in research ancestry: **1** (`af2b084ff0b1`)
- Candidate regression tests at research PIN: **1**; exact content matches: **1**
- Stable-only paths: **0**
- Semantic disposition: **NOT_REVIEWED**
- Source files to inspect: `internal/runtime/acp/acp.go`
- Candidate test paths: `internal/runtime/acp/pipe_error_test.go`
- Found test functions (not executed):
  - `internal/runtime/acp/pipe_error_test.go:15: func TestIsPipeWriteError(t *testing.T) {`
  - `internal/runtime/acp/pipe_error_test.go:69: func TestNudge_ReturnsNilWhenStdinAlreadyClosedByWait(t *testing.T) {`
- Required next action: read stable fix and current implementation, determine equivalence or applicable alternative, execute targeted regression tests in isolated candidate only after authorization.

### 4. 750ee90205f0 — fix(runtime): keep secret SetMeta values out of tmux argv (#6537) (#6650)

- Stable SHA: `750ee90205f0496907cd4804ded06d868193d1bf`
- Classification: `HIGH`, `NO_PATCH_EQUIVALENT`
- Original leads in research ancestry: **1** (`cdf5a0fff44e`)
- Candidate regression tests at research PIN: **4**; exact content matches: **1**
- Stable-only paths: **0**
- Semantic disposition: **NOT_REVIEWED**
- Source files to inspect: `internal/runtime/ssh/provider.go`, `internal/runtime/tmux/session_env_file.go`, `internal/runtime/tmux/tmux.go`
- Candidate test paths: `internal/runtime/ssh/provider_test.go`, `internal/runtime/tmux/session_env_file_integration_test.go`, `internal/runtime/tmux/session_env_file_test.go`, `scripts/runtime_tmux_manifest_test.go`
- Found test functions (not executed):
  - `internal/runtime/ssh/provider_test.go:70: func TestProvider_StartLaunchesTmuxSession(t *testing.T) {`
  - `internal/runtime/ssh/provider_test.go:99: func TestProvider_StartKeepsSecretEnvOutOfArgv(t *testing.T) {`
  - `internal/runtime/tmux/session_env_file_integration_test.go:24: func TestSecretEnvIsAbsentFromProcCmdline(t *testing.T) {`
  - `internal/runtime/tmux/session_env_file_test.go:14: func TestNewSessionKeepsSecretEnvOutOfArgv(t *testing.T) {`
  - `internal/runtime/tmux/session_env_file_test.go:49: func TestNewSessionKeepsInertEnvOnArgv(t *testing.T) {`
  - `scripts/runtime_tmux_manifest_test.go:18: func TestRuntimeTmuxManifestMatchesCanonicalLinuxIntegrationInventory(t *testing.T) {`
  - `scripts/runtime_tmux_manifest_test.go:29: func TestRuntimeTmuxManifestDiscoveryUsesCanonicalLinuxPlatform(t *testing.T) {`
- Required next action: read stable fix and current implementation, determine equivalence or applicable alternative, execute targeted regression tests in isolated candidate only after authorization.

### 5. 4cf6497abb54 — fix(security): backport fsspec CVE-2026-104851 and Go 1.26.9 / x/net v0.60.0 to hotfix/1.5.1 (#7388, #7387) (#7511)

- Stable SHA: `4cf6497abb548956689b0beefd7a32a560e3c388`
- Classification: `HIGH`, `NO_PATCH_EQUIVALENT`
- Original leads in research ancestry: **2** (`a070dc3586a1, 6127254ac925`)
- Candidate regression tests at research PIN: **1**; exact content matches: **0**
- Stable-only paths: **0**
- Semantic disposition: **NOT_REVIEWED**
- Source files to inspect: *no matching Go source in selected file list; inspect remaining paths manually*
- Candidate test paths: `scripts/container_tool_security_test.go`
- Found test functions (not executed):
  - `scripts/container_tool_security_test.go:14: func TestContainerCLIToolsRebuildWithPatchedGRPC(t *testing.T) {`
  - `scripts/container_tool_security_test.go:70: func TestAgentImageRebuildsBDAndGCWithPatchedGRPC(t *testing.T) {`
- Required next action: read stable fix and current implementation, determine equivalence or applicable alternative, execute targeted regression tests in isolated candidate only after authorization.

### 6. c61ed85c1dca — fix(security): backport #7579 x/net v0.60.0 for rebuilt gh, dolt and bd to hotfix/1.5.1 (#7621)

- Stable SHA: `c61ed85c1dca231a8715c1d556893550917bd157`
- Classification: `HIGH`, `NO_PATCH_EQUIVALENT`
- Original leads in research ancestry: **1** (`01286f8a43c6`)
- Candidate regression tests at research PIN: **1**; exact content matches: **0**
- Stable-only paths: **0**
- Semantic disposition: **NOT_REVIEWED**
- Source files to inspect: *no matching Go source in selected file list; inspect remaining paths manually*
- Candidate test paths: `scripts/container_tool_security_test.go`
- Found test functions (not executed):
  - `scripts/container_tool_security_test.go:14: func TestContainerCLIToolsRebuildWithPatchedGRPC(t *testing.T) {`
  - `scripts/container_tool_security_test.go:70: func TestAgentImageRebuildsBDAndGCWithPatchedGRPC(t *testing.T) {`
- Required next action: read stable fix and current implementation, determine equivalence or applicable alternative, execute targeted regression tests in isolated candidate only after authorization.

### 7. 17844961fdc2 — fix(orphan-sweep): backport #7895 to hotfix/1.5.1 (protect foreign claims on shared rig stores by default) (#8230)

- Stable SHA: `17844961fdc2b362ba60687c67c6b5104c2fb996`
- Classification: `HIGH`, `NO_PATCH_EQUIVALENT`
- Original leads in research ancestry: **1** (`81928b7a925f`)
- Candidate regression tests at research PIN: **5**; exact content matches: **1**
- Stable-only paths: **0**
- Semantic disposition: **NOT_REVIEWED**
- Source files to inspect: `cmd/gc/claim_identity_provenance.go`, `cmd/gc/cmd_agent.go`, `cmd/gc/cmd_agent_is_foreign.go`, `cmd/gc/main.go`, `cmd/gc/metrics_census_gen.go`
- Candidate test paths: `cmd/gc/claim_identity_provenance_test.go`, `cmd/gc/cmd_agent_is_foreign_test.go`, `cmd/gc/frontdoor_di_guard_test.go`, `internal/bootstrap/packs/core/pack_orders_test.go`, `internal/session/assignee_identities_test.go`
- Found test functions (not executed):
  - `cmd/gc/claim_identity_provenance_test.go:66: func TestClaimIdentityProvenance_Matrix(t *testing.T) {`
  - `cmd/gc/claim_identity_provenance_test.go:116: func TestClaimIdentityProvenance_AgreesWithPoolGateOnQualifiedIdentities(t *testing.T) {`
  - `cmd/gc/cmd_agent_is_foreign_test.go:103: func TestAgentIsForeign_VerdictsAndExitCodes(t *testing.T) {`
  - `cmd/gc/cmd_agent_is_foreign_test.go:150: func TestAgentIsForeign_CannotAnswerExitsTwo(t *testing.T) {`
  - `cmd/gc/frontdoor_di_guard_test.go:54: func TestFrontDoorStoreFreeFilesStayStoreFree(t *testing.T) {`
  - `cmd/gc/frontdoor_di_guard_test.go:118: func TestSnapshotInfoOnlyFilesStayOnInfoAccessors(t *testing.T) {`
  - `internal/bootstrap/packs/core/pack_orders_test.go:32: func TestCoreOrdersValidate(t *testing.T) {`
  - `internal/bootstrap/packs/core/pack_orders_test.go:85: func TestNudgeOnRouteOrder(t *testing.T) {`
- Required next action: read stable fix and current implementation, determine equivalence or applicable alternative, execute targeted regression tests in isolated candidate only after authorization.

### 8. a7b14d4cb61a — fix(work): hand-backport revision-guarded release from #7384 to 1.5.1 (without #7021) (#7581)

- Stable SHA: `a7b14d4cb61a0c0e7f8446802d0e5f50eb029896`
- Classification: `HIGH`, `NO_PATCH_EQUIVALENT`
- Original leads in research ancestry: **2** (`5139b90c346b, 042193bad633`)
- Candidate regression tests at research PIN: **2**; exact content matches: **0**
- Stable-only paths: **0**
- Semantic disposition: **NOT_REVIEWED**
- Source files to inspect: `cmd/gc/pool_session_name.go`, `cmd/gc/session_beads.go`, `cmd/gc/work_assignment.go`, `internal/beads/conditional_writes_resolve.go`
- Candidate test paths: `cmd/gc/work_assignment_release_race_test.go`, `internal/beads/conditional_writes_resolve_internal_test.go`
- Found test functions (not executed):
  - `cmd/gc/work_assignment_release_race_test.go:16: func TestWorkReleaseConditionalWritesPreservesNewIncarnation(t *testing.T) {`
  - `cmd/gc/work_assignment_release_race_test.go:126: func TestWorkReleaseConditionalWritesAtomicCleanup(t *testing.T) {`
  - `internal/beads/conditional_writes_resolve_internal_test.go:53: func TestCondWritesStampZeroValueIsUnset(t *testing.T) {`
  - `internal/beads/conditional_writes_resolve_internal_test.go:62: func TestCondWritesStampStampAndRead(t *testing.T) {`
- Required next action: read stable fix and current implementation, determine equivalence or applicable alternative, execute targeted regression tests in isolated candidate only after authorization.

### 9. 4f60dd0d78fd — fix(beads): give SQLiteStore and FileStore the atomic terminal close (#6745)

- Stable SHA: `4f60dd0d78fd22cb083566c31dafe4525c504e7e`
- Classification: `HIGH`, `NO_PATCH_EQUIVALENT`
- Original leads in research ancestry: **1** (`f99ab5fc4226`)
- Candidate regression tests at research PIN: **8**; exact content matches: **2**
- Stable-only paths: **0**
- Semantic disposition: **NOT_REVIEWED**
- Source files to inspect: `cmd/gc/class_store_emit.go`, `internal/beads/atomic_close_memstore.go`, `internal/beads/beadstest/atomic_close_conformance.go`, `internal/beads/filestore_conditional.go`, `internal/beads/sqlite_store_conditional.go`
- Candidate test paths: `cmd/gc/class_store_emit_test.go`, `internal/beads/caching_store_conditional_test.go`, `internal/beads/filestore_atomic_close_test.go`, `internal/beads/memstore_test.go`, `internal/beads/native_dolt_store_metadata_cas_test.go`, `internal/beads/sqlite_store_atomic_close_test.go`, `internal/beads/sqlite_store_closed_test.go`, `internal/beads/sqlite_store_conformance_test.go`
- Found test functions (not executed):
  - `cmd/gc/class_store_emit_test.go:151: func TestClassStoreDoorMutationEmitsExactlyOneBeadEvent(t *testing.T) {`
  - `cmd/gc/class_store_emit_test.go:244: func TestEmittingClassStoreAtomicCloseHonorsBackingCapability(t *testing.T) {`
  - `internal/beads/caching_store_conditional_test.go:19: func TestCachingStoreAtomicCloserConformance(t *testing.T) {`
  - `internal/beads/caching_store_conditional_test.go:40: func TestCachingStoreConditionalWriterConformance(t *testing.T) {`
  - `internal/beads/filestore_atomic_close_test.go:19: func TestFileStoreAtomicCloserConformance(t *testing.T) {`
  - `internal/beads/filestore_atomic_close_test.go:34: func TestFileStoreAtomicCloseFencesAcrossInstances(t *testing.T) {`
  - `internal/beads/memstore_test.go:13: func TestMemStore(t *testing.T) {`
  - `internal/beads/memstore_test.go:26: func TestMemStoreCreateUsesSerializableTimestamp(t *testing.T) {`
- Required next action: read stable fix and current implementation, determine equivalence or applicable alternative, execute targeted regression tests in isolated candidate only after authorization.

### 10. b8307276e2a9 — fix(split-storage): backport close-gate/cascade census legs and per-id relic refusal to hotfix/1.5.1 (#7480, #7487, #7430) (#7582)

- Stable SHA: `b8307276e2a92b75a840e6b77e1b00289eb4a2b3`
- Classification: `HIGH`, `NO_PATCH_EQUIVALENT`
- Original leads in research ancestry: **3** (`d57f949728e5, 60d6f0f85095, 4b8c9234349e`)
- Candidate regression tests at research PIN: **17**; exact content matches: **0**
- Stable-only paths: **2**
- Semantic disposition: **NOT_REVIEWED**
- Source files to inspect: `cmd/gc/assigned_work_residency.go`, `cmd/gc/build_desired_state.go`, `cmd/gc/by_id_relic_proof.go`, `cmd/gc/by_id_residency.go`, `cmd/gc/city_runtime.go`
- Candidate test paths: `cmd/gc/assigned_work_class_binding_test.go`, `cmd/gc/assigned_work_residency_test.go`, `cmd/gc/assigned_work_scope_test.go`, `cmd/gc/by_id_relic_proof_test.go`, `cmd/gc/pool_session_name_test.go`, `cmd/gc/session_beads_close_atomic_test.go`, `cmd/gc/session_beads_current_claim_clear_test.go`, `cmd/gc/session_beads_handoff_orphan_test.go`
- Paths only in stable: `cmd/gc/session_work_guard.go`, `cmd/gc/split_store_work_legs_hotfix_helpers_test.go`
- Found test functions (not executed):
  - `cmd/gc/assigned_work_class_binding_test.go:54: func TestSessionWakeFilterKeepsAClaimOnTheClassBindingArm(t *testing.T) {`
  - `cmd/gc/assigned_work_class_binding_test.go:76: func TestSessionWakeFilterKeepsAClaimRecordedUnderTheBindingRef(t *testing.T) {`
  - `cmd/gc/assigned_work_residency_test.go:82: func TestAssignedWorkSweepPlanIsByteIdenticalOnASingleStoreCity(t *testing.T) {`
  - `cmd/gc/assigned_work_residency_test.go:101: func TestAssignedWorkSweepPlanCollapsesALeadingBindingLeg(t *testing.T) {`
  - `cmd/gc/assigned_work_scope_test.go:44: func TestFilterAssignedWorkBeadsForSessionWakeKeepsOnlyReachableAssigneeSources(t *testing.T) {`
  - `cmd/gc/assigned_work_scope_test.go:117: func TestFilterAssignedWorkBeadsForSessionWakeWithStoresProjectsSurvivingStores(t *testing.T) {`
  - `cmd/gc/by_id_relic_proof_test.go:76: func TestRefusedCityDeniesTheRelicItsLiveCensusProves(t *testing.T) {`
  - `cmd/gc/by_id_relic_proof_test.go:189: func TestRefusedCityCensusProvesARelicBehindAnEngineThatCannotCarryTheStamp(t *testing.T) {`
- Required next action: read stable fix and current implementation, determine equivalence or applicable alternative, execute targeted regression tests in isolated candidate only after authorization.

### 11. 6a817dc1b823 — fix(storage): clear the retained work-store copies after a proven migration (#7074)

- Stable SHA: `6a817dc1b8230cc43e54dbe399a4523b4f2663a5`
- Classification: `HIGH`, `NO_PATCH_EQUIVALENT`
- Original leads in research ancestry: **1** (`fb076128589b`)
- Candidate regression tests at research PIN: **11**; exact content matches: **2**
- Stable-only paths: **0**
- Semantic disposition: **NOT_REVIEWED**
- Source files to inspect: `cmd/gc/cmd_storage.go`, `cmd/gc/infra_class_clear.go`, `cmd/gc/infra_class_migrate.go`, `cmd/gc/infra_class_recover.go`, `cmd/gc/storage_boot.go`
- Candidate test paths: `cmd/gc/infra_class_clear_crash_resume_test.go`, `cmd/gc/infra_class_clear_phase_matrix_test.go`, `cmd/gc/infra_class_clear_test.go`, `cmd/gc/infra_class_migrate_edge_payload_test.go`, `cmd/gc/infra_class_migrate_test.go`, `cmd/gc/infra_class_recover_test.go`, `cmd/gc/relic_census_boot_test.go`, `cmd/gc/storage_boot_outcome_event_test.go`
- Found test functions (not executed):
  - `cmd/gc/infra_class_clear_crash_resume_test.go:162: func TestTheClearNeverReAddsAnEdgeAcrossACrash(t *testing.T) {`
  - `cmd/gc/infra_class_clear_crash_resume_test.go:196: func TestTheClearChecksItsBoundaryAgainAfterAKill(t *testing.T) {`
  - `cmd/gc/infra_class_clear_phase_matrix_test.go:212: func TestReviewPhaseMatrixFileStore(t *testing.T) { runPhaseMatrix(t, false, false) }`
  - `cmd/gc/infra_class_clear_phase_matrix_test.go:213: func TestReviewPhaseMatrixCascading(t *testing.T) { runPhaseMatrix(t, true, false) }`
  - `cmd/gc/infra_class_clear_test.go:30: func TestMigratedCityStopsServingAClosedStepFromTheWorkCopy(t *testing.T) {`
  - `cmd/gc/infra_class_clear_test.go:89: func TestAnUnclearedMigratedCityRefusesBootAndTheMigrationRepairsIt(t *testing.T) {`
  - `cmd/gc/infra_class_migrate_edge_payload_test.go:109: func TestInfraMigrationCarriesAnEdgePayloadToTheBinding(t *testing.T) {`
  - `cmd/gc/infra_class_migrate_edge_payload_test.go:141: func TestInfraMigrationLeavesAPayloadlessEdgeCarryingNothing(t *testing.T) {`
- Required next action: read stable fix and current implementation, determine equivalence or applicable alternative, execute targeted regression tests in isolated candidate only after authorization.

### 12. 7ca3e4f8a34b — fix(session): record gc session kill's intent before stopping the runtime (#6749) (#6762)

- Stable SHA: `7ca3e4f8a34b2653b2c6317478ad9c7df65e1cf1`
- Classification: `HIGH`, `NO_PATCH_EQUIVALENT`
- Original leads in research ancestry: **1** (`5a10c58da6aa`)
- Candidate regression tests at research PIN: **5**; exact content matches: **0**
- Stable-only paths: **1**
- Semantic disposition: **NOT_REVIEWED**
- Source files to inspect: `cmd/gc/cmd_session.go`, `cmd/gc/nudge_dispatcher.go`, `cmd/gc/session_beads.go`, `cmd/gc/session_reconciler.go`, `internal/api/handler_session_errors.go`
- Candidate test paths: `cmd/gc/cmd_session_kill_fence_test.go`, `cmd/gc/cmd_session_kill_poke_test.go`, `cmd/gc/nudge_dispatcher_test.go`, `cmd/gc/session_kill_fence_reconcile_test.go`, `internal/session/kill_fence_test.go`
- Paths only in stable: `cmd/gc/cmd_session_kill_fence.go`
- Found test functions (not executed):
  - `cmd/gc/cmd_session_kill_fence_test.go:90: func TestCmdSessionKill_RecordsKillIntentBeforeStoppingRuntime(t *testing.T) {`
  - `cmd/gc/cmd_session_kill_fence_test.go:143: func TestCmdSessionKill_ReconcileBetweenIntentAndTeardownLeavesKilledRowAlone(t *testing.T) {`
  - `cmd/gc/cmd_session_kill_poke_test.go:80: func TestCmdSessionKill_PokesControllerAfterSleep(t *testing.T) {`
  - `cmd/gc/cmd_session_kill_poke_test.go:123: func TestCmdSessionKill_PokeFailureIsNonFatal(t *testing.T) {`
  - `cmd/gc/nudge_dispatcher_test.go:28: func TestPingNudgeWakeSocketNoListenerIsNoOp(t *testing.T) {`
  - `cmd/gc/nudge_dispatcher_test.go:36: func TestPingNudgeWakeSocketEmptyCityPathIsNoOp(_ *testing.T) {`
  - `cmd/gc/session_kill_fence_reconcile_test.go:28: func TestReconcileSessionBeads_KillFencedRowIsLeftAlone(t *testing.T) {`
  - `cmd/gc/session_kill_fence_reconcile_test.go:90: func TestReconcileSessionBeads_StaleKillFenceHealsNormally(t *testing.T) {`
- Required next action: read stable fix and current implementation, determine equivalence or applicable alternative, execute targeted regression tests in isolated candidate only after authorization.

### 13. b95d83a7efa0 — fix(beads): keep gc-owned proxied scopes out of bd's user-level shared server (#6697) (#6705)

- Stable SHA: `b95d83a7efa0e6104ec1107d333605d20f90d953`
- Classification: `HIGH`, `NO_PATCH_EQUIVALENT`
- Original leads in research ancestry: **1** (`f8d656f5d273`)
- Candidate regression tests at research PIN: **7**; exact content matches: **3**
- Stable-only paths: **0**
- Semantic disposition: **NOT_REVIEWED**
- Source files to inspect: `cmd/gc/bd_env.go`, `cmd/gc/beads_provider_lifecycle.go`, `cmd/gc/beads_shared_server.go`, `cmd/gc/cmd_doctor.go`, `cmd/gc/template_resolve.go`
- Candidate test paths: `cmd/gc/beads_provider_script_shared_server_linux_test.go`, `cmd/gc/beads_shared_server_test.go`, `internal/beads/contract/shared_server_test.go`, `internal/doctor/checks_proxied_shared_server_test.go`, `test/acceptance/beads_proxied_default_test.go`, `test/acceptance/beads_proxied_shared_server_test.go`, `test/test-resources.toml`
- Found test functions (not executed):
  - `cmd/gc/beads_provider_script_shared_server_linux_test.go:33: func TestProviderScriptPinsSharedServerOffForProxiedScopes(t *testing.T) {`
  - `cmd/gc/beads_provider_script_shared_server_linux_test.go:84: func TestProviderScriptLeavesSharedServerAloneForDirectScopes(t *testing.T) {`
  - `cmd/gc/beads_shared_server_test.go:43: func TestProxiedRuntimeEnvPinsBdSharedServerOff(t *testing.T) {`
  - `cmd/gc/beads_shared_server_test.go:68: func TestProviderLifecycleEnvPinsSharedServerOffOnlyForInitializingProxiedCity(t *testing.T) {`
  - `internal/beads/contract/shared_server_test.go:41: func TestEnsureSharedServerDisabledPinsBdInitTemplateAndKeepsItsComments(t *testing.T) {`
  - `internal/beads/contract/shared_server_test.go:79: func TestEnsureSharedServerDisabledReplacesAnExistingOnPin(t *testing.T) {`
  - `internal/doctor/checks_proxied_shared_server_test.go:39: func TestProxiedSharedServerCheckIsOnlyRegisteredForProxiedScopes(t *testing.T) {`
  - `internal/doctor/checks_proxied_shared_server_test.go:45: func TestProxiedSharedServerCheck(t *testing.T) {`
- Required next action: read stable fix and current implementation, determine equivalence or applicable alternative, execute targeted regression tests in isolated candidate only after authorization.

### 14. d9bc8e6385af — fix: gc 1.5.1 supervisor core fixes (split from #6881) (#7076)

- Stable SHA: `d9bc8e6385afd10bd2df94ac0305c4dd4c084da4`
- Classification: `HIGH`, `NO_PATCH_EQUIVALENT`
- Original leads in research ancestry: **2** (`f176ae42f54d, 9d1f0159f3c1`)
- Candidate regression tests at research PIN: **50**; exact content matches: **18**
- Stable-only paths: **1**
- Semantic disposition: **NOT_REVIEWED**
- Source files to inspect: `cmd/gc/api_state.go`, `cmd/gc/bd_close_actor.go`, `cmd/gc/beads_provider_lifecycle.go`, `cmd/gc/city_registry.go`, `cmd/gc/cmd_bd.go`
- Candidate test paths: `cmd/gc/api_contract_agents_test.go`, `cmd/gc/api_contract_async_helpers_test.go`, `cmd/gc/api_contract_async_test.go`, `cmd/gc/api_contract_beads_test.go`, `cmd/gc/api_contract_config_mail_test.go`, `cmd/gc/api_contract_extmsg_test.go`, `cmd/gc/api_contract_harness_test.go`, `cmd/gc/api_contract_rigs_events_test.go`
- Paths only in stable: `internal/beads/native_dolt_store_ready_outcome_test.go`
- Required next action: read stable fix and current implementation, determine equivalence or applicable alternative, execute targeted regression tests in isolated candidate only after authorization.

### 15. 1125ef0923e4 — fix(stop): fail closed when gc stop cannot confirm every session stopped (#6764)

- Stable SHA: `1125ef0923e49b913a68872b4c50a9d6a646992f`
- Classification: `MEDIUM`, `NO_PATCH_EQUIVALENT`
- Original leads in research ancestry: **1** (`82fb15a653eb`)
- Candidate regression tests at research PIN: **2**; exact content matches: **0**
- Stable-only paths: **0**
- Semantic disposition: **NOT_REVIEWED**
- Source files to inspect: `cmd/gc/cmd_stop.go`
- Candidate test paths: `cmd/gc/cmd_stop_test.go`, `cmd/gc/main_test.go`
- Found test functions (not executed):
  - `cmd/gc/cmd_stop_test.go:55: func TestCmdStopWaitsForStandaloneControllerExit(t *testing.T) {`
  - `cmd/gc/cmd_stop_test.go:166: func TestCmdStopWallClockTimeoutBoundsDirectStop(t *testing.T) {`
  - `cmd/gc/main_test.go:72: func TestRunReportsMutuallyExclusiveFlagViolations(t *testing.T) {`
  - `cmd/gc/main_test.go:86: func TestRunDoesNotLeakPersistentCityOrRigFlags(t *testing.T) {`
- Required next action: read stable fix and current implementation, determine equivalence or applicable alternative, execute targeted regression tests in isolated candidate only after authorization.

### 16. cd5a45acc3a8 — fix(doltorphan): never delete a live Dolt data dir when lsof times out (backport #7138) (#7507)

- Stable SHA: `cd5a45acc3a80a2ade483131a24ca8fa1b3b87bb`
- Classification: `LOW`, `NO_PATCH_EQUIVALENT`
- Original leads in research ancestry: **1** (`1fd5c3dc5858`)
- Candidate regression tests at research PIN: **1**; exact content matches: **0**
- Stable-only paths: **0**
- Semantic disposition: **NOT_REVIEWED**
- Source files to inspect: `internal/doltorphan/sweep.go`
- Candidate test paths: `internal/doltorphan/sweep_test.go`
- Found test functions (not executed):
  - `internal/doltorphan/sweep_test.go:63: func TestSweep_RemovesOldMarkedUnheldDir(t *testing.T) {`
  - `internal/doltorphan/sweep_test.go:81: func TestSweep_SkipsDirYoungerThanMinAge(t *testing.T) {`
- Required next action: read stable fix and current implementation, determine equivalence or applicable alternative, execute targeted regression tests in isolated candidate only after authorization.

### 17. 3992f80e70cb — fix(deps): backport #8165 to hotfix/1.5.1 (Go 1.26.10 for GO-2026-6809, certifi 2026.10.19) (#8235)

- Stable SHA: `3992f80e70cb59cff0ed8b81ec42bf0814768219`
- Classification: `MEDIUM`, `NO_PATCH_EQUIVALENT`
- Original leads in research ancestry: **1** (`b941bd330f41`)
- Candidate regression tests at research PIN: **1**; exact content matches: **0**
- Stable-only paths: **0**
- Semantic disposition: **NOT_REVIEWED**
- Source files to inspect: *no matching Go source in selected file list; inspect remaining paths manually*
- Candidate test paths: `scripts/container_tool_security_test.go`
- Found test functions (not executed):
  - `scripts/container_tool_security_test.go:14: func TestContainerCLIToolsRebuildWithPatchedGRPC(t *testing.T) {`
  - `scripts/container_tool_security_test.go:70: func TestAgentImageRebuildsBDAndGCWithPatchedGRPC(t *testing.T) {`
- Required next action: read stable fix and current implementation, determine equivalence or applicable alternative, execute targeted regression tests in isolated candidate only after authorization.

### 18. 2affbf30c6bb — fix(deps): bump otel log modules to v0.21.0 for GO-2026-6615 (#7056)

- Stable SHA: `2affbf30c6bb2dbe8b2453190824669922605979`
- Classification: `HIGH`, `NO_PATCH_EQUIVALENT`
- Original leads in research ancestry: **1** (`58b61ecd5848`)
- Candidate regression tests at research PIN: **2**; exact content matches: **0**
- Stable-only paths: **0**
- Semantic disposition: **NOT_REVIEWED**
- Source files to inspect: `internal/telemetry/recorder.go`
- Candidate test paths: `internal/beads/bdstore_exec_internal_test.go`, `internal/telemetry/recorder_test.go`
- Found test functions (not executed):
  - `internal/beads/bdstore_exec_internal_test.go:26: func TestExecCommandRunnerTimesOut(t *testing.T) {`
  - `internal/beads/bdstore_exec_internal_test.go:50: func TestExecCommandRunnerWithEnvContextHonorsParentDeadline(t *testing.T) {`
  - `internal/telemetry/recorder_test.go:30: func TestStatusStr(t *testing.T) {`
  - `internal/telemetry/recorder_test.go:39: func TestTruncateOutput_Short(t *testing.T) {`
- Required next action: read stable fix and current implementation, determine equivalence or applicable alternative, execute targeted regression tests in isolated candidate only after authorization.

## Review ledger contract

The TSV covers **all 172** records. A reviewer must supply one of `PRESENT`, `SUPERSEDED`, `REQUIRED`, `NOT_APPLICABLE`, `UNRESOLVED` together with code and test evidence.
Do not edit the original W002.5 input. Review notes and dispositions belong in a reviewed copy of the ledger, with provenance.
A `PRESENT` or `SUPERSEDED` verdict requires comparison of the actual behavior and corresponding independent test evidence; code search alone cannot certify it.
Security advisories and nested toolchain dependency versions require actual vulnerability-policy evaluation, not only version-string comparison.

## Boundaries

- No code compiled, tests run, AI session started, source checkout changed, or P1 authorized.
- No merge/cherry-pick or automatic source rewriting.
- This packet is sufficient to begin semantic review, not to conclude it.
