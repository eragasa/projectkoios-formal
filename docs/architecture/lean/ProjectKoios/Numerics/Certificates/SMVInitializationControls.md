# Inspectable initialization conditions and controls

**Source:** [SMVInitializationControls.lean](../../../../../../ProjectKoios/Numerics/Certificates/SMVInitializationControls.lean). **Namespace:** `ProjectKoios.Numerics.Certificates.SMVInitialization`. **Ownership:** local Numerics certificate consequences, not a replacement Mathlib or physical state framework. Import this module for the new generic corollaries; the original checker and all frozen concrete replays remain unchanged.

## Model and meaning

For ordered trials $T$ and an outer isometry $B$, set $A=B^\dagger T$, $Y=BA$ and $S=A^\dagger A$. The existing `lowdinInitialFrame B T` is $F_0=Y(\sqrt S)^{-1}$, identified with symmetric orthonormalization in the imported source adapter. It is not a separately authored or canonical-subspace-only oracle. Löwdin 1950, DOI `10.1063/1.1747632`, printed p. 367, Eqs. (15), (17), supplies the source construction/orthonormality; SMV arXiv `cond-mat/0108084v1`, p. 5, Eqs. (22)–(23), supplies the projected-trial form. Löwdin's $S$ is an overlap correction; the full Gram here corresponds to his $I+S$.

`Certificate.MatrixConditions` gathers the exact finite-word validity, $B^\dagger B=I$, $\rho>0$, $R^2=S$ and $R-\rho I=L^\dagger L$ requirements. The executable conditions concern finite complex binary64 words and Gaussian-rational factors, not an existence claim for arbitrary complex matrices. Budget and residual comparison are separate. `Certificate.reconstructionPower` computes the exact rational value identified with $D=\|\widehat F R-Y\|_F^2$ under the four validity premises alone.

## Paper-to-Lean proof support

| Paper condition or implication | Inspectable declaration, under `Certificate` | Exact boundary |
|---|---|---|
| Matrix requirements, nonnegative budget and $D\le\rho^2b$ | `check_iff_matrixConditions` | Full iff for the actual exact-root checker |
| Rational $D$ denotes the squared Frobenius residual | `reconstructionPower_eq_norm_sq` | Requires finite validity of all four word matrices |
| Accepted root conditions force $S\succ0$ and full projected rank | `overlap_posDef_of_check`, `projected_rank_of_check` | No assertion that any proposed data satisfy them |
| Rank-deficient projected trials reject | `check_false_of_projected_rank_loss` | Ambient-trial independence is unnecessary for this implication |
| $F_0^\dagger F_0=I$ and $F_0R=Y$ | `lowdin_frame_of_check` | Uses existing construction, positive-root identification and reconstruction lemmas |
| Wrong ordered frame rejects at zero budget | `check_false_of_zero_budget_wrong_frame` | Applies even with the same Gram/projector; does not assert control existence |
| $D>\rho^2b$ rejects | `check_false_of_residual_gt` | Other checks may also fail |
| $D=\rho^2b_+$ accepts; smaller $b_-$ rejects | `check_at_boundary`, `check_below_boundary` | Matrix conditions, positive floor and supplied preset equality remain hypotheses |
| Admissible zero residual accepts at zero budget | `check_zero_residual` | No generic root/frame encoding existence |

The existing `Certificate.check_sound` still supplies $\|\widehat F-F_0\|_F^2\le b$. The new lemmas are explicit generic supporting consequences, not source equations attributed to Löwdin and not additional numerical evidence. `tests/lean/SMVInitializationControls.lean` applies them in eight dimension-generic clients without a particular matrix realization.

## Dependencies and exclusions

Native pinned APIs include `Matrix.PosDef.mulVec_injective`, `LinearMap.finrank_range_of_inj`, `Matrix.rank_conjTranspose_mul_self` and `CFC.sqrt_mul_self`, with the existing Project Koios positive-floor and initialization soundness results. The conceptual proof schematic is owned by the Lean module. There is no new solver, runtime arithmetic proof, producer authentication, physical-window identification, mesh convergence or arbitrary-rank execution claim. The prior rank-three saved-output checks, frozen checkpoints, paper source and private previews are not edited or relabeled by this addition.
