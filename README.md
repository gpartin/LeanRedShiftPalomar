# C19 structure factor and coupled phase gap

This repository is a focused, standalone Palomar-compatible formalization of
two bounded results first developed in the pinned
[`LeanRedShiftDerivation`](https://github.com/gpartin/LeanRedShiftDerivation/tree/e2f41976c32b3ef60470aa27f9eea6dcb10cbc26)
release archived at [Zenodo](https://doi.org/10.5281/zenodo.24236840).

It does not import or depend on the older repository. `Challenge.lean` is the
small independent statement surface. `Solution.lean`
contains proofs of the identically named declarations. `comparator.json`
requires Comparator to match all five definitions and both theorems, with
NanoDa enabled.

The result is deliberately narrow. It proves an algebraic positivity property
of the displayed C19 symbol and coupled phase branch. It does not establish
formation, nonlinear stability, a physical photon or particle, gravity,
absolute scale, or observational agreement.

## Build

```text
lake update
lake build Challenge Solution
```

The project is pinned to Lean/Mathlib `v4.35.0-rc2`, Palomar's current minimum
when this wrapper was prepared.

[Support independent mathematical research](https://emergentphysicslab.com/sponsor)
