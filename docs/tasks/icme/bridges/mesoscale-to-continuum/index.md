# Mesoscale to continuum engineering models

## Objective

Connect evolving mesoscale structure to averaged constitutive, transport or moving-interface data
used by engineering-scale solvers.

## Candidate transfers

- microstructure-dependent elastic or plastic response;
- effective diffusion, mobility or conductivity tensors;
- interface location, velocity and curvature data;
- latent heat or source terms;
- averaged damage, porosity or phase fractions; and
- constitutive updates for FEM, CFD or ALE models.

## Obligations

- define the averaging window and scale-separation regime;
- preserve frame, unit and reference-configuration conventions;
- prove or assume the required homogenization and compactness results explicitly;
- distinguish instantaneous closure from history-dependent constitutive behavior;
- state how topology changes and unresolved interfaces are represented;
- bind moving-domain quantities through a valid Reynolds-transport/ALE formulation;
- prove the geometric conservation law for the selected mesh update; and
- expose mesoscale discretization, closure and continuum-solver errors separately.

## Status

Deferred. It should begin only after a specific downstream engineering consumer and one identified
mesoscale observable require the bridge.
