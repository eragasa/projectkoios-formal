# `ProjectKoios/Numerics/Certificates/SMVInitializationControls.lean`

All names below extend namespace `ProjectKoios.Numerics.Certificates.SMVInitialization.Certificate`. These are supporting lemmas, not newly promoted principal theorems. Their quantifiers are dimension-generic; they assert no representable witness or numerical execution at arbitrary ranks.

| Stable ID | Declaration | Kind | Status | Scope and premises |
|---|---|---|---|---|
| `NUMERICS-SMV-INIT-DEF-006` | `ProjectKoios.Numerics.Certificates.SMVInitialization.Certificate.MatrixConditions` | structure | implemented | finite valid words, exact outer Gram, positive root floor, exact root square and shifted-root Gram factor; excludes budget |
| `NUMERICS-SMV-INIT-DEF-007` | `ProjectKoios.Numerics.Certificates.SMVInitialization.Certificate.reconstructionPower` | definition | implemented | exact rational squared reconstruction residual; no normalization |
| `NUMERICS-SMV-INIT-LEM-001` | `ProjectKoios.Numerics.Certificates.SMVInitialization.Certificate.check_iff_matrixConditions` | lemma | proved; no admissions | full iff between checker acceptance and matrix conditions, nonnegative budget and residual inequality |
| `NUMERICS-SMV-INIT-LEM-002` | `ProjectKoios.Numerics.Certificates.SMVInitialization.Certificate.reconstructionPower_eq_norm_sq` | lemma | proved; no admissions | four finite-word validity premises identify rational residual with squared complex Frobenius norm |
| `NUMERICS-SMV-INIT-LEM-003` | `ProjectKoios.Numerics.Certificates.SMVInitialization.Certificate.overlap_posDef_of_check` | lemma | proved; no admissions | accepted positive-root conditions imply positive-definite projected overlap |
| `NUMERICS-SMV-INIT-LEM-004` | `ProjectKoios.Numerics.Certificates.SMVInitialization.Certificate.projected_rank_of_check` | lemma | proved; no admissions | acceptance implies full column rank after projection |
| `NUMERICS-SMV-INIT-LEM-005` | `ProjectKoios.Numerics.Certificates.SMVInitialization.Certificate.check_false_of_projected_rank_loss` | lemma | proved; no admissions | deficient projected rank implies rejection without needing ambient trial independence |
| `NUMERICS-SMV-INIT-LEM-006` | `ProjectKoios.Numerics.Certificates.SMVInitialization.Certificate.lowdin_frame_of_check` | lemma | proved; no admissions | acceptance implies orthonormality of the existing input-derived Löwdin frame and reconstruction with the decoded positive root |
| `NUMERICS-SMV-INIT-LEM-007` | `ProjectKoios.Numerics.Certificates.SMVInitialization.Certificate.check_false_of_zero_budget_wrong_frame` | lemma | proved; no admissions | a genuinely different candidate fails at zero tolerance even if Gram and projector agree |
| `NUMERICS-SMV-INIT-LEM-008` | `ProjectKoios.Numerics.Certificates.SMVInitialization.Certificate.check_false_of_residual_gt` | lemma | proved; no admissions | strict residual-budget violation implies rejection independently of other checks |
| `NUMERICS-SMV-INIT-LEM-009` | `ProjectKoios.Numerics.Certificates.SMVInitialization.Certificate.check_at_boundary` | lemma | proved; no admissions | supplied matrix conditions and exact equality at nonnegative preset budget imply acceptance |
| `NUMERICS-SMV-INIT-LEM-010` | `ProjectKoios.Numerics.Certificates.SMVInitialization.Certificate.check_below_boundary` | lemma | proved; no admissions | the same data reject at every strictly smaller preset budget; uses positive root floor |
| `NUMERICS-SMV-INIT-LEM-011` | `ProjectKoios.Numerics.Certificates.SMVInitialization.Certificate.check_zero_residual` | lemma | proved; no admissions | matrix conditions and zero residual imply acceptance at zero budget |
