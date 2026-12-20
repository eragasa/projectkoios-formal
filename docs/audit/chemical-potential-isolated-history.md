# Qualified finite chemical-potential candidate history

This is the exact historical projection of original record 211 from work/parameterized-character-mixer, HEAD 21b2599fb65dc175fd586e8275839ca49935e144 plus its preserved dirty inventory. The original text is unchanged. IDs and temporary paths are donor-local historical locators, not reassigned canonical validation records or fresh results. Current evidence belongs to [AUD-VAL-236](trusted-base-audit.md#aud-val-236), provenance to [AUD-SRC-084](source-library-provenance.md#aud-src-084) and the history route to [AUD-HIST-014](validation-history.md#aud-hist-014).

The original reference to 210 means [donor-local independent-mode history](fermi-dirac-isolated-history.md#fermi-val-210), not canonical validation 210. Historical logs are not recovered or reauthenticated by this integration. No neighboring thermal-density candidate, numerical root-finding, material normalization or external calculation is adopted.

<a id="chemical-val-211"></a>

## `AUD-VAL-211` — Exact finite chemical-potential existence and uniqueness

On the unchanged branch base, toolchain, and manifest of `AUD-VAL-210`, `ChemicalPotential.lean` gives the finite Fermi–Dirac count for explicit weights. `CM-FERMI-LEM-003` proves strict monotonicity with nonnegative weights and positive capacity; `THM-005` proves the exact open range by the two infinite-chemical-potential limits and the intermediate value theorem. `THM-006` gives a unique finite real solution for an interior prescribed count at positive Physlib temperature. `LEM-004` recovers the native Gibbs expectation with all weights equal to one. These are exact finite-inventory results, not a solver, a statement at zero absolute temperature, or a material choice of normalization.

The strict owner target passed (5,220 jobs). Five exact controls passed under warnings as errors: a zero-weight spectator, a positive-temperature unique interior target, rejection of each finite endpoint, and the constant midpoint count at inverse temperature zero. The targeted `ProjectKoios.Audit` build passed (9,756 jobs, 23 existing warnings); coverage recorded 1,866 proved rows and 1,886 unique named reports. All four new proofs use only `propext`, `Classical.choice`, and `Quot.sound`. Pins, the new Mermaid schematic, scoped admission markers, and `git diff --check` were checked. No repository-wide build, dependency change, calculator run, or Git promotion was performed.

Logs: `/private/tmp/koios-chemical-potential.loB68J/`. Source and control SHA-256s are `b2a7895da5981452caf6b507ddedb6505912b63c7924bf36262bc5a1a073e5c5` and `0819bc51fef2b0e5d638fb4cd460d3ab31d9733bdaa70f7f094cf29ccbd604ba`; strict and affected log SHA-256s are `a034e821c40d0845e8c30face409d0a8a75764bb5090a1b1c2dec6dc981873fb` and `b69e19b6fd18b84db428846527b8972d4d5d1baf822c1643d7ae0dea79a3f849`.
