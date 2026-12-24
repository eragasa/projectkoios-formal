# Selector-output proof map

These are reading aliases for the complete [mathematical proof](NUMERICS-FROZEN-SELECTION-THM-001-selector-output.tex), not additional Lean declarations. The seven directed edges are identical to the dossier's TikZ rendering. D denotes decoded data; R the range witness; T the dual trace bound; G the raw Gram bound; B the combined budget; and S soundness. The R and G branches deliberately distinguish an exact selected subspace from approximate raw-column orthonormality.

```mermaid
flowchart TD
  D["D: decoded data"] --> R["R: range witness"]
  D --> T["T: dual trace bound"]
  D --> G["G: raw Gram bound"]
  R --> B["B: combined budget"]
  T --> B
  B --> S["S: soundness"]
  G --> S
```
