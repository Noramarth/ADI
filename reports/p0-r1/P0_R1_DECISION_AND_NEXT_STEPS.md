# ADI P0-R1 — Resolution candidate (NOT adopted)

## Findings confirmed

The source P0 audit reports `BLOCKED` for P0 closure/P1, but confirms 49 unique acyclic work packages, 119 baseline dependencies, 201 traceability rows, 157 test IDs, and 29 conceptual + 15 technological decisions represented. T015 detailed policy remains proposed.

## Changes in candidate

- `W028`: limited to offline/fake ACP protocol work, absolutely no real model turn.
- `W031`: requires `W030` effective zero-extra-spend control and `W033` tool/credential sandbox.
- `W017`: requires the actual `W015` broker and `W016` protected evidence store.
- `W023`: builds Git integration on synthetic refs but cannot promote officially until independent `W024` exists.
- `W037`: required before `W040`, `W041` and `W043` (PCR/IID).
- `W032` builds UI components; final GUI-01..24 validation is `W040/W042`, with ONB end-to-end validation extended to later packages.
- Existing work package identities W001-W049 preserved; DAG remains acyclic.
- Editorial cleanup of LaTeX fragments, T014 adopted status, GUI-15, ONB-18, sources pinned to inspected Gas City SHA.
- T015 preview/capture interpretation remains **PROPOSED**, not silently adopted.
- Technical decision traceability now references concrete test/gate IDs, not just work packages.
- No missing host or financial evidence is fabricated.

## Outstanding, not closed by this candidate

1. **T015 normative decision:** operator must explicitly accept/revise detailed v0.1 rules. Proposed safety sequence: metadata-only preview -> capture isolated snapshot -> content inspection/audit -> project admission.
2. **W002:** choose and verify baseline SHA, dependencies/licences/toolchains, local build feasibility. Current inspected candidate `6dce31bbb68e31a95482815050a0ace951be47ce` is NOT automatically approved.
3. **W003:** per-component inventory and protected/disabled/removed decisions based on pinned upstream.
4. **W005:** actual host preflight for filesystem, namespace/AppArmor/Podman, credentials boundary, and financial gate; do not claim proven provider-side zero-credit use.
5. **W004:** complete end-to-end test-to-acceptance mapping where one package alone cannot certify a property.
6. Independently reaudit the candidate documents and graph before P0 closure; P1 remains unapproved.

## Installation (operator-controlled; does not run Codex)

Download the ZIP to `~/Downloads`; inspect its contents; then use a backup-preserving copy:

```bash
cd ~/projects/adi || exit 1
mkdir -p docs/adi/backups/P0-before-R1
cp -a docs/adi/*.md docs/adi/*.json docs/adi/*.csv docs/adi/backups/P0-before-R1/
unzip -o ~/Downloads/ADI_P0_R1_CANDIDATE.zip 'docs/adi/*' -d .
python3 tools/validate_package.py
git diff --check
git diff -- docs/adi
```

The manifest retains the original `file`/`bytes`/`sha256` field contract, so the existing validator should still run. The originals are backed up; no command touches Gas City or real projects. As an additional check, run the bundled `P0_R1_VERIFY.py` before installation and from the ADI root after copying it.

**If any unexpected output or differences occur, stop before committing.**
