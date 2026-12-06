# Multiscale bridge architecture

## Purpose

A scale bridge connects a selected fine model to a selected coarse or reduced model. It is not a
name-only correspondence between variables and it is not established by passing numerical values
between programs.

## Required bridge components

Each concrete bridge should identify:

1. fine and coarse state spaces;
2. admissibility and regularity predicates;
3. units, coordinates, gauges, reference states and boundary conditions;
4. reduction and, where meaningful, reconstruction or lifting maps;
5. observables at both scales;
6. invariants or conservation laws intended to survive reduction;
7. an exact consistency statement or an approximation relation;
8. validity-domain and conditioning hypotheses;
9. model, truncation, discretization, arithmetic and solver errors;
10. source, implementation and certificate identities; and
11. external calibration, validation and scientific-review obligations.

A typical observable comparison has the form

\[
\lVert O_c(Rx)-O_f(x)\rVert
\le \varepsilon_{\mathrm{model}}
 + \varepsilon_{\mathrm{truncation}}
 + \varepsilon_{\mathrm{discretization}}
 + \varepsilon_{\mathrm{arithmetic}}
 + \varepsilon_{\mathrm{solver}}.
\]

The terms may live in different spaces and cannot be added until their norms, reference objects,
units and transports have been reconciled.

## Composition

```mermaid
flowchart LR
    F[Fine model and assumptions]
    R[Reduction map]
    C[Coarse model]
    OF[Fine observable]
    OC[Coarse observable]
    E[Explicit error relation]
    X[External calibration and validation]

    F --> R --> C
    F --> OF
    C --> OC
    OF --> E
    OC --> E
    X -. does not transfer automatically .-> E
```

Bridge composition requires compatible intermediate carriers and validity regimes. Two individually
proved approximations do not automatically compose if they use different reference configurations,
units, boundary conditions, probability measures or error norms.

## Lean placement

Do not create a broad `ProjectKoios.Multiscale` catch-all merely from this plan. Put initial
mathematics in its semantic subject area and record the vertical composition in task documents and
crosswalks. Extract a reusable bridge structure only after at least two concrete bridges require the
same definitions and composition lemmas.

## Ownership

Formal owns the mathematical bridge and checker soundness. Runtime owners retain numerical data
structures, solvers and export adapters. Scientific applications retain material selection,
calibration, adequacy thresholds and interpretation. A Lean theorem validates only its encoded
proposition under its assumptions.
