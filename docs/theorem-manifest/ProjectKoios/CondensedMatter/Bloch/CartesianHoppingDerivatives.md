# `ProjectKoios/CondensedMatter/Bloch/CartesianHoppingDerivatives.lean`

These are exact derivatives of a supplied finite Cartesian hopping symbol. They do not certify any numerical Hamiltonian, band derivative, or transport of a spectral cluster.

| Statement ID | Lean declaration | Kind | Proof status | Mathematical content | Assumptions / authorities |
|---|---|---|---|---|---|
| `CM-BLOCH-JET-DEF-001` | `ProjectKoios.CondensedMatter.Bloch.cartesianHoppingPhase` | definition | implemented | positive phase from the Cartesian pairing of momentum and displacement | Cartesian units are reciprocal; no extra two-pi factor in the phase definition |
| `CM-BLOCH-JET-DEF-002` | `ProjectKoios.CondensedMatter.Bloch.cartesianHoppingSymbol` | definition | implemented | finite matrix synthesis over an explicit term inventory | each term is included even if multiple terms share a displacement |
| `CM-BLOCH-JET-LEM-001` | `ProjectKoios.CondensedMatter.Bloch.deriv_cartesianHoppingSymbol_entry` | lemma | proved; no admissions | first entry derivative multiplies the blocks by the imaginary displacement component | one real Cartesian line derivative at any base point; axioms: `propext`, `Classical.choice`, `Quot.sound` |
| `CM-BLOCH-JET-THM-001` | `ProjectKoios.CondensedMatter.Bloch.deriv_cartesianHoppingSymbol_mixed_entry` | theorem | proved; no admissions | a second entry derivative multiplies the blocks by the negative product of the two displacement components | finite block synthesis, any two Cartesian components including repetition; not a band Hessian; axioms: `propext`, `Classical.choice`, `Quot.sound` |
