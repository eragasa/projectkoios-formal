# `ProjectKoios/Papers/SouzaMarzariVanderbilt2001/MixedOuterWindow.lean`

| Stable ID | Declaration | Kind | Status | Scope and premises |
|---|---|---|---|---|
| `SMV2001-MIXING-DEF-001` | `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.mixProjectorInput` | definition | implemented | Equation (20) mixes previous output and previous input in the same ambient coordinates |
| `SMV2001-MIXING-LEM-001` | `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.mixProjectorInput_one` | lemma | proved; no admissions | setting the weight to one discards the previous mixed input |
| `SMV2001-MIXING-LEM-002` | `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.mixProjectorInput_mem_Icc` | lemma | proved; no admissions | one convex mixing step preserves the positive contraction interval, not idempotence |
| `SMV2001-MIXING-DEF-002` | `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.mixedInputHistory` | definition | implemented | recursively apply equation (20) from a supplied seed and output history |
| `SMV2001-MIXING-THM-001` | `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.mixedInputHistory_mem_Icc` | theorem | proved; no admissions | every step stays between zero and identity, for a seed and outputs in that interval and a mixing weight in $[0,1]$; no convergence |
| `SMV2001-MIXING-DEF-003` | `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.mixedNeighborOperator` | definition | implemented | weighted ambient sum with the frozen inputs in equation (19) |
| `SMV2001-MIXING-LEM-003` | `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.mixedNeighborOperator_isHermitian` | lemma | proved; no admissions | Hermitian input matrices and real weights, even signed |
| `SMV2001-MIXING-DEF-004` | `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.mixedOuterWindowOperator` | definition | implemented | equation (21) compresses the sum in the supplied outer frame |
| `SMV2001-MIXING-LEM-004` | `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.mixedOuterWindowOperator_apply` | lemma | proved; no admissions | native inner-product entry formula; no ambient-window invariance hypothesis |
| `SMV2001-MIXING-DEF-005` | `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.leadingMixedOuterWindowFrame` | definition | implemented | noncomputable lift of a leading eigenframe, including ties |
| `SMV2001-MIXING-THM-002` | `ProjectKoios.Papers.SouzaMarzariVanderbilt2001.leadingMixedOuterWindowFrame_maximizes_score` | theorem | proved; no admissions | feasible lifted frame maximizes the frozen mixed trace score for exact orthonormal outer and admissible frames; not descent of the unmixed mesh objective |
