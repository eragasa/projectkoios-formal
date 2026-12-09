# Mathematics path migration

**Scope:** Local `work/mathematics-layout` candidate based on [Formal `e64189e15e2c2387b11350015b404b06cf20a669`](https://github.com/eragasa/projectkoios-formal/tree/e64189e15e2c2387b11350015b404b06cf20a669). That revision contains the old paths. Use the commit containing this document for the migrated paths.

## Path correspondence

Remove the `ForMathlib/` component, then apply the four source filename mappings below. Dotted imports follow the same mapping. Declaration names and theorem IDs are unchanged.

| Former root | Current root | Inventory |
|---|---|---|
| [`ProjectKoios/Mathematics/ForMathlib/`](https://github.com/eragasa/projectkoios-formal/tree/e64189e15e2c2387b11350015b404b06cf20a669/ProjectKoios/Mathematics/ForMathlib) | [`ProjectKoios/Mathematics/`](../../ProjectKoios/Mathematics/) | 27 former Lean modules, 26 current |
| `docs/architecture/lean/ProjectKoios/Mathematics/ForMathlib/` | [`docs/architecture/lean/ProjectKoios/Mathematics/`](../architecture/lean/ProjectKoios/Mathematics/) | 7 architecture mirrors |
| `docs/theorem-manifest/ProjectKoios/Mathematics/ForMathlib/` | [`docs/theorem-manifest/ProjectKoios/Mathematics/`](../theorem-manifest/ProjectKoios/Mathematics/) | 8 declaration manifests |
| [`proofs/Mathematics/ForMathlib/`](https://github.com/eragasa/projectkoios-formal/tree/e64189e15e2c2387b11350015b404b06cf20a669/proofs/Mathematics/ForMathlib) | [`proofs/Mathematics/`](../../proofs/Mathematics/) | 20 proof dossiers and 4 bibliographies |

The following paths are relative to their respective Mathematics roots:

| Former Lean file | Current Lean file |
|---|---|
| `Analysis/Distribution/SchwartzSpace/ScaledCutoff.lean` | [`Analysis/Distribution/SchwartzSpace/CompactSupport.lean`](../../ProjectKoios/Mathematics/Analysis/Distribution/SchwartzSpace/CompactSupport.lean) |
| `Analysis/Distribution/TemperedLocalization.lean` | [`Analysis/Distribution/TemperedDistribution.lean`](../../ProjectKoios/Mathematics/Analysis/Distribution/TemperedDistribution.lean) |
| `Analysis/Distribution/SobolevFirstOrder.lean` and `Analysis/Distribution/SobolevLaplacian.lean` | [`Analysis/Distribution/Sobolev.lean`](../../ProjectKoios/Mathematics/Analysis/Distribution/Sobolev.lean) |

See the [Mathematics placement inventory](../architecture/mathematics-placement.md) for the full subject check against pinned Mathlib.

## Evidence and citation pins

- Preserve historical audit identities, claims, commands, hashes, and source paths. For example, open [source-library provenance at the pre-migration revision](https://github.com/eragasa/projectkoios-formal/blob/e64189e15e2c2387b11350015b404b06cf20a669/docs/audit/source-library-provenance.md) to follow its old relative links against the matching tree. Older audit records still refer to their own recorded revisions or working-tree evidence, not necessarily this base.
- A citation to an old snapshot retains its old revision and path. Do not splice the new path into an old pin. Live navigation in Formal uses checkout-relative links to the new files.
- To cite the migrated sources or dossiers from another repository, first verify the new paths at a commit available from the cited host. Then update the revision and path together (and recheck any line anchors). The migration does not change proof status, confer publication authority, or make old validation receipts evidence for a new tree.

## Local verification

Before the filename alignment in the table above, the root migration candidate passed the repository audit with 1,832 proved theorem or lemma rows and 1,852 named axiom reports, and all 32 affected dossier PDFs built with citations and cross-references resolved. After filename alignment, the local audit passed again with the same coverage, and the three dossiers affected by the alignment rebuilt with resolved citations and cross-references. These checks cover the two local working-tree stages, not an immutable migrated revision or any scientific claim.
