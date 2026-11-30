# ADI — Development Specifications v1.0

**State:** Architecture Freeze candidate / design-only. No fork, implementation, pilot certification, or real-project execution has been authorized by these files alone.

This folder is the **Markdown-first handoff package** for ADI development. The documents are converted from the existing LaTeX specifications without changing their normative status. Keep all documents versioned in Git. Do not use the PDFs or LaTeX copies as a competing, mutable source of truth.

## Canonical documents

- [Master Architecture & Execution Specification v1.0](ADI_Master_Architecture_Execution_Spec_v1.0.md) — architecture, obligations, acceptance gates, trust boundaries, work packages and decisions.
- [ADI-T014 — Operator GUI & Live Prompt Control v0.2](ADI_T014_GUI_Live_Prompt_Spec_v0.2.md) — **ADOPTED**.
- [ADI-T015 — Project Creation, Import & Adoption v0.1](ADI_T015_Project_Onboarding_Import_Adoption_Spec_v0.1.md) — four user-requested project flows **CONFIRMED**; detailed T015 policies are **PROPOSED**.
- [Implementation Dependency DAG v1.0](ADI_Implementation_DAG_v1.0.json) — **DESIGN_ONLY_NOT_EXECUTED**; machine-readable work packages.
- [Contract & Test Traceability v1.0](ADI_Traceability_v1.0.csv) — mapping decisions and tests to work packages, not measured PASS results.

## Rules for implementation agents

1. **Do not treat a proposed or inferred decision as adopted.** The Master records T015's mixed approval status explicitly.
2. **Do not start autonomous development against real projects**, including Entyra or any other production repository. The pilot certification gate is mandatory.
3. **Do not weaken security or financial gates** to gain progress. Codex/ACP Linux sandbox compatibility and actual zero-paid-credit enforcement remain unverified.
4. **Do not infer test success from test declarations**. The traceability CSV is an acceptance plan, not execution evidence.
5. **Do not confuse this README with authorization to implement.** The operator must separately authorize implementation or a bounded next phase.
6. **Use the dependency DAG, not document order**, to identify independent permitted work. After authorization, respect the single global scheduler, Root of Trust, and consolidated human-blocker protocol.
7. **Keep updated changes versioned**. Normative edits require the authority and revision process in the Master. Progress logs, review notes, Codex Goals and AGENTS.md do not override accepted contracts.

## Suggested repository layout

```text
docs/adi/
  README.md
  ADI_Master_Architecture_Execution_Spec_v1.0.md
  ADI_T014_GUI_Live_Prompt_Spec_v0.2.md
  ADI_T015_Project_Onboarding_Import_Adoption_Spec_v0.1.md
  ADI_Implementation_DAG_v1.0.json
  ADI_Traceability_v1.0.csv
```

## Non-normative formatting note

The original LaTeX sources and PDF remain historical/rendering artifacts. The Markdown conversion turns tabular environments into GitHub-flavored Markdown tables and the original TikZ process chart into an equivalent Mermaid diagram. Normative wording has not been intentionally changed. Review the conversion diff before design freeze.

## P0-R1 candidate overlay (NOT ACCEPTED)

Files in this bundle propose repairs to the P0 audit findings, without changing the adoption status of T015 or authorizing P1. The original ADI-MASTER-v1.0 remains in `ARCHITECTURE_FREEZE_REVIEW`. Reaudit hashes and cross-file consistency after controlled installation. More host/baseline evidence and explicit T015 adoption are required. See `P0_R1_DECISION_AND_NEXT_STEPS.md` in the bundle root.
