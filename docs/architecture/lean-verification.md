# Lean verification architecture

## Role

Lean owns exact mathematical semantics, encoded physical-model propositions, proofs and checker soundness. The [scientific layer cake](scientific-layers.md) separates these semantic roles from language/runtime ownership, and the common [work-specific argument layer](../../ProjectKoios/Papers/README.md) retains all authors' argument fidelity, adaptations and contribution attribution without replacing reusable subject APIs.

For the separately planned exact direct-matrix certificate profile, Lean is the mathematical and final certificate-acceptance authority of `projectkoios-formal`. Its responsibilities are listed below; they are not a claim that the still-missing byte/parser/finalizer implementation exists:

- canonical original-byte decoding or a proved equivalent decoding boundary;
- domain-separated authentication;
- exact certificate semantics;
- transport from computational rational-complex values to `ℂ`;
- exact Hermiticity and derived-quantity lemmas;
- instantiation of the pinned ordered-spectrum theorems;
- validation and binding of both required native conformance records;
- the final authoritative disposition and result; and
- checker/result soundness plus axiom and admission reporting.

A Rust or Mojo conformance record is not a Lean theorem. Native agreement is a mandatory Phase 1
acceptance premise, but it cannot replace Lean authentication, semantic soundness, or theorem
application.

## Source layout

Current module documentation is [mirrored from actual Lean source paths](lean/index.md). This general verification architecture is deliberately outside that mirror; migration plans belong under their subject in `docs/tasks/`.

Lean source remains under `ProjectKoios/`, not a new `lean/src/` tree. The [module layout](../module-layout.md) records current subjects, while the scientific architecture identifies their roles rather than imposing generic `Continuous/` and `Discrete/` package roots.

| Surface | Role |
|---|---|
| Current `Mathematics/ForMathlib/` and adopted mathematical APIs | subject-shaped reusable continuous/discrete mathematics; target grouping `Math/<Mathlib subject suffix>`, not migrated here |
| Current physical subjects, including `QuantumMechanics/`, `CondensedMatter/` and `DensityFunctionalTheory/` | adopted physical carriers and exact model/representation bridges; target grouping `Physics/<Physlib or Alpha subject suffix>`, not migrated here |
| `BandGauge/` and `Numerics/` | their existing exact algebra, application, numerical and certificate subjects as distinguished in the module map; not blanket labels for approximate computation |
| `Papers/<Work>/` | identified work-specific arguments for all authors, including Kohn–Sham and Ragasa; root documentation only, no new work `.lean` module, per-work child or migration |
| `Formal/` | harness-specific responsibilities, not a replacement scientific model framework |

There is no common `Physics/Finite/` bucket: exact finite systems and finite approximations retain their physical subject and an explicit representation role. `Numerics/` has no universal upstream mirror; it reuses qualified Mathlib, FloatLib and LeanCert surfaces for their distinct responsibilities, while pure exact numerical-analysis extensions retain Mathlib-shaped placement. Target folder grouping does not rename established declaration namespaces.

The exact module path for future certificate-binding code remains subject to its implementation Gate 0 layout amendment. Existing `BandGauge/Papers/`, KS/HK and source-facing analytic declarations retain their current names and IDs until a separately reviewed migration.

## Planned checker boundary

The Lean route must independently cover:

1. canonical primitive decoding from the original body and envelope bytes;
2. domain-separated package authentication;
3. normalized rational-complex semantics;
4. exact Hermiticity and matrix-role checks;
5. derivation of differences and Frobenius quantities;
6. theorem-profile conclusions;
7. canonical parsing and comparison of the Rust and Mojo conformance records; and
8. final disposition under the frozen missing/failure precedence.

If any original-byte step is left to a native executable, it becomes an explicit trusted boundary and
must not be described as kernel-checked. Native records must be data inputs to a Lean finalizer, not
assumptions or foreign proof objects.

## Validation

Lean changes require at minimum:

- affected-module/consumer compilation and the relevant audit, reusing populated `.lake` state and applying the repository's explicit full-build escalation gates;
- explicit `#print axioms` coverage for public checker, finalizer, and soundness declarations;
- no `sorry`, `admit`, custom axiom, or opaque external premise;
- immutable Lake dependency revisions and recorded toolchain identity;
- standard and domain-separated digest vectors; and
- cross-language fixture agreement without importing Rust, Mojo, or Python results as theorem
  assumptions.

## Current status

The mathematical theorem profile exists. The byte parser, SHA-256 implementation, executable
checker, native-record parser, authoritative finalizer, result parser, and cross-language binding
theorems do not exist.
