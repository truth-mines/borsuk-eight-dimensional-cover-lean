# An 86-Part Borsuk Partition in Eight Dimensions (Lean 4)

Every bounded subset of Euclidean eight-space of positive diameter $D$ is the disjoint union of 86 sets, each of squared diameter at most $(599677/600000)\,D^2$. The factor is below one, so each part has diameter strictly less than $D$. Hence the eight-dimensional Borsuk number satisfies $b(8) \le 86$.

This improves Tolmachev's bound $b(8) \le 89$ ([arXiv:2611.16775v1](https://arxiv.org/abs/2611.16775), November 2026) and Lassak's classical bound $b(8) \le 129$ (1982). The manuscript is Hexagon deposit [`hexagon:2612.00805v1`](https://hexagonmath.org/2612.00805v1).

This repository is a standalone, machine-checked Lean 4.35.0 formalization over Mathlib, packaged for the [Palomar Registry](https://palomar-registry.org).

## Compared headline theorems

[`comparator.json`](comparator.json) compares two theorems in [`Challenge.lean`](Challenge.lean) against [`Solution.lean`](Solution.lean). Both are stated over Mathlib's `EuclideanSpace ℝ (Fin 8)`, `Bornology.IsBounded`, and `Metric.diam`, with no project definitions.

- `BorsukEightDimensionalCover.borsuk_partition`: for bounded `A` with `0 < Metric.diam A`, there are 86 pairwise disjoint sets with union `A`, each with `Metric.diam (P i) ^ 2 ≤ (599677 / 600000) * Metric.diam A ^ 2`.
- `BorsukEightDimensionalCover.borsuk_partition_diam_lt`: the same, with `Metric.diam (P i) < Metric.diam A` for every part, that is, $b(8) \le 86$.

Parts may be empty, so this is a partition into at most 86 nonempty sets. The hypotheses allow infinite and nonclosed sets. The bound applies to each part itself, not to its closure.

## Proof outline

1. **Lens reduction** ([`Lens.lean`](BorsukEightDimensionalCover/Lens.lean), [`Jung.lean`](BorsukEightDimensionalCover/Jung.lean)). Scale to diameter one. Jung's theorem gives an enclosing ball of radius $2/3$. A farthest point of the closure gives a second enclosing ball of radius one. After an isometry, the set lies in the lens $B(0, 2/3) \cap B((2/3)e_8, 1)$.
2. **Lower layer** ([`Axis.lean`](BorsukEightDimensionalCover/Axis.lean), [`Parity.lean`](BorsukEightDimensionalCover/Parity.lean), [`SignCone.lean`](BorsukEightDimensionalCover/SignCone.lean), [`SectorMembership.lean`](BorsukEightDimensionalCover/SectorMembership.lean), [`AxisAngle.lean`](BorsukEightDimensionalCover/AxisAngle.lean), [`Lower.lean`](BorsukEightDimensionalCover/Lower.lean)). Below height $81/200$, color horizontal directions by 14 signed axes and 64 even sign vectors. This is the configuration of Tolmachev's Proposition 5.2 with $m = 7$. Exact rational estimates show that two unit directions of one color have inner product at least $-61/1000$.
3. **Upper layer** ([`Upper.lean`](BorsukEightDimensionalCover/Upper.lean)). Above height $81/200$, identify horizontal space with the sum-zero hyperplane in $\mathbb{R}^8$ and color by a greatest coordinate. This gives 8 simplex sectors with inner product at least $-7/9$.
4. **Assembly** ([`Layers.lean`](BorsukEightDimensionalCover/Layers.lean), [`Cover.lean`](BorsukEightDimensionalCover/Cover.lean), [`Partition.lean`](BorsukEightDimensionalCover/Partition.lean), [`DiameterReduction.lean`](BorsukEightDimensionalCover/DiameterReduction.lean)). The angular bounds give pointwise squared-distance bounds within each color. The largest is $599677/600000$. Pulling the 86 colors back to the original set gives the partition.

## Repository layout

| File | Role |
| :--- | :--- |
| [`Challenge.lean`](Challenge.lean) | Mathlib-only statements of the two compared theorems |
| [`Solution.lean`](Solution.lean) | Solution root importing `BorsukEightDimensionalCover` for Palomar Comparator |
| [`BorsukEightDimensionalCover.lean`](BorsukEightDimensionalCover.lean) | Library root re-exporting all modules |
| [`BorsukEightDimensionalCover/`](BorsukEightDimensionalCover) | Proof modules listed in the outline above |
| [`comparator.json`](comparator.json) | Palomar Comparator configuration |
| [`formalization.yaml`](formalization.yaml) | Palomar metadata: sources, scope, automation, fidelity, and review |
| [`.github/workflows/palomar-preflight.yml`](.github/workflows/palomar-preflight.yml) | Palomar mechanical preflight (pinned `PalomarSubmission` workflow) |

## Verification

```sh
lake exe cache get
lake build
```

`lake build` builds `Challenge` (whose theorems end in `sorry` by design) and `Solution`. The proofs use no `sorry`, no `native_decide`, and only the axioms `propext`, `Classical.choice`, and `Quot.sound`.

## Attribution and license

[`Jung.lean`](BorsukEightDimensionalCover/Jung.lean) is adapted from `Formalization/JungsTheorem.lean` in [sneed-and-feed/lean-theorems-2](https://github.com/sneed-and-feed/lean-theorems-2/blob/4802ac1ed552f6e688375205e795681465133826/Formalization/JungsTheorem.lean) (CC0 1.0). Agentic LLM workflows contributed to the proof, the formalization, and this packaging under human supervision; see [`formalization.yaml`](formalization.yaml).

Released under the [MIT License](LICENSE).
