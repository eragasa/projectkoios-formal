---
name: formal-lean-review
description: Review a bounded Lean change or source-to-Lean API crosswalk in projectkoios-formal. Check actual propositions, pinned-library reuse, source assumptions, declaration presentation, documentation and affected validation. Use for requested local reviews and formalization-readiness checks, not automatic upstream PR activity.
license: Apache-2.0
compatibility: Pi-compatible Agent Skills format; use the existing repository checkout and pinned Lean/Lake environment.
---

# Formal Lean review and source/API alignment

This is a task workflow subordinate to [AGENTS.md](../../../AGENTS.md), not another policy file.
Read [agent workflow](../../../docs/agent-workflow.md) and only the repository documents relevant to
this review. Attribution and changes from the Physlib workflows are in [NOTICE.md](NOTICE.md).

## 1. Bound the requested review

- Identify the question, selected files/declarations and definition of done. Use scope already
  supplied by the request; ask only when a genuinely missing boundary prevents a useful check.
- Inspect the actual final files, relevant diff **and untracked additions**. Preserve unrelated
  dirty work. A review request alone does not authorize applying fixes.
- Default to the existing checkout. Do not fetch, clone, add/remove worktrees, install toolchains,
  update dependencies, stage, commit, push or post comments as a side effect of this workflow.
- Do not run scripts from an untrusted PR merely because they appear in a proposed diff.
- This skill does not authorize delegation. Execute directly unless the current request or
  applicable operator instructions separately authorize it.

## 2. Establish identity and library fit

- Record repository/branch/commit, dirty-state limits, Lean/Lake versions, `lean-toolchain` and
  `lake-manifest.json` identity for any compilation or reproducibility conclusion.
- Inspect relevant pinned Mathlib, Physlib and PhyslibAlpha declarations, including their full
  types and dependencies; distinguish bounded searches from proofs of absence.
- Record candidate paths/revisions, hypotheses, fit and limitations. Prefer adequate native APIs
  over duplicate definitions, assumed endpoint packages or compatibility facades.
- Use public native identities. Do not bypass module opacity, suppress linters or raise heartbeat
  budgets merely to make a prototype appear accepted.

## 3. Compare propositions, not just names

- State what is actually supplied and what is concluded. Check domain, dimensions, scalars,
  regularity, finiteness/integrability, conventions, representative versus a.e. meaning and witnesses.
- For an algorithm, inspect the arithmetic model, evaluation/reduction order, range/exceptional
  cases and the interpretation of output equalities. An arbitrary rounding function is not IEEE
  arithmetic, and exact-real algebra is not a floating-point backend refinement.
- Test a suspicious omission with the smallest legitimate counterexample/control when within scope.
  Label scratch controls, diagnostics, compilation and actual correctness theorems separately.
- For source-bound claims, apply [reference crosswalk policy](../../../docs/reference-crosswalk-policy.md):
  identify exact work/version/locator and assumption/adaptation delta. Do not invent canonical
  literature identities or treat bibliographic metadata as mathematical source verification.
- Keep source transcription, translation, notes, kernel proof and human/scientific acceptance distinct.

## 4. Check mathematical and documentary structure

- Verify semantic module/namespace placement and real dependency consumers. A requested proof task
  must not be replaced with a documentation-only API map or an assumed final interface.
- Follow [Lean code standards](../../../docs/lean-code-standards.md): native module/declaration
  documentation, explicit conventions and source locators, and a truthful renderable proof schematic.
- Match `DEF` to constructions, `LEM`/`lemma` to supporting results and `THM`/`theorem` to principal
  results. Preserve established IDs/propositions unless a reviewed migration authorizes changes.
- Review the manifest, crosswalk and complete textbook companion where applicable. A diagram,
  citation list or tactic summary is not a complete human-readable proof.
- Do not describe planned or missing declarations as proved/defined in module prose.

## 5. Validate only the applicable surface

- Documentation-only work needs relevant link, format, source-reference or rendering checks;
  compile Lean only when a changed status/trust/reproducibility claim requires replay evidence.
- Lean changes require changed modules, bounded affected consumers and the relevant audit coverage;
  report axiom/admission and pin checks appropriate to that surface.
- Reuse populated `.lake` state. Escalate to a full build only under the repository's stated gates;
  neither an unconditional full build nor an inherited blanket no-build rule is appropriate.
- Record exact commands, tree/pin identity, outcomes and unavailable checks. Never call an unrun
  check passing, targeted compilation a full build, or a prior exact-tree receipt a descendant check.
- Do not execute upstream `report.py`, install a reviewer service or add persistent runtime state.

## 6. Return an actionable bounded conclusion

Use the available `actionable-review` skill when present. Keep these dimensions separate:

- Findings: `MUST_FIX`, `HUMAN_DECISION_REQUIRED`, `SAFE_TO_DEFER`, `NO_ACTION_REQUIRED`.
- Technical outcome: `CHANGES_REQUIRED`, `REVIEW_INCONCLUSIVE`, `NO_BLOCKING_FINDINGS`.
- Operator request: `NONE`, `CLARIFICATION_REQUIRED`, `DECISION_REQUIRED`,
  `AUTHORIZATION_REQUIRED`, `OUTCOME_CONFIRMATION_REQUIRED`.

For each retained finding give evidence, consequence and the smallest next action. Do not replace
these with numeric alignment scores or ask the operator to certify unfamiliar technical evidence.
Report changed paths if fixes were separately authorized, actual checks, scope limits and remaining
obligations. A local author review is not independent or human acceptance.

For an actual proposed Physlib contribution, separately read its current contribution/AI policies;
this local adaptation does not relax them or authorize AI-authored PR communication. No upstream
posting, approval, publication or scientific acceptance is performed by this skill.
