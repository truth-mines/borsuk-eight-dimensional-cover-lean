module

public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Topology.MetricSpace.Bounded

/-!
# An 86-Part Borsuk Partition in Eight Dimensions

The Borsuk number `b(n)` is the least `m` such that every bounded subset of `ℝⁿ` of positive
diameter `D` can be partitioned into `m` subsets of diameter strictly less than `D`.

This challenge states two headline theorems over Mathlib's `EuclideanSpace ℝ (Fin 8)` and
`Metric.diam`:

1. `borsuk_partition`: every bounded set `A ⊆ ℝ⁸` of positive diameter `D` is the union of 86
   pairwise disjoint (possibly empty) sets, each of squared diameter at most
   `(599677 / 600000) D²`.
2. `borsuk_partition_diam_lt`: the same 86 sets each have diameter strictly less than `D`.
   Hence `b(8) ≤ 86`.

**Scope.**
- The hypotheses allow infinite sets and sets that are not closed. The diameter bound applies to
  each part as a subset of `A`. It is not a bound for a closure or a covering superset.
- Parts may be empty. Empty parts only allow fewer than 86 nonempty parts.
- The squared-diameter factor is `599677 / 600000 < 1`. So the uniform contraction
  `d_{8,86} ≤ √(599677 / 600000) < 0.999731` holds for the 86-part diameter constant.

**Literature.** This improves Tolmachev's bound `b(8) ≤ 89` (arXiv:2611.16775v1, 2026) and
Lassak's classical bound `b(8) ≤ 129` (1982). The accompanying manuscript is Hexagon deposit
`hexagon:2612.00805v1` (https://hexagonmath.org/2612.00805v1).
-/

set_option autoImplicit false

public section

namespace BorsukEightDimensionalCover

/-- **86-part Borsuk partition with uniform contraction.** Every bounded set of positive
diameter in Euclidean eight-space is the disjoint union of 86 (possibly empty) sets, each of
squared diameter at most `(599677 / 600000)` times the squared diameter of the set. -/
theorem borsuk_partition
    (A : Set (EuclideanSpace ℝ (Fin 8))) (hb : Bornology.IsBounded A)
    (hpos : 0 < Metric.diam A) :
    ∃ P : Fin 86 → Set (EuclideanSpace ℝ (Fin 8)), (⋃ i, P i) = A ∧
      Pairwise (fun i j => Disjoint (P i) (P j)) ∧
      ∀ i, Metric.diam (P i) ^ 2 ≤ (599677 / 600000 : ℝ) * Metric.diam A ^ 2 := by
  sorry

/-- **`b(8) ≤ 86`.** Every bounded set of positive diameter in Euclidean eight-space is the
disjoint union of 86 (possibly empty) sets, each of diameter strictly less than the diameter of
the set. -/
theorem borsuk_partition_diam_lt
    (A : Set (EuclideanSpace ℝ (Fin 8))) (hb : Bornology.IsBounded A)
    (hpos : 0 < Metric.diam A) :
    ∃ P : Fin 86 → Set (EuclideanSpace ℝ (Fin 8)), (⋃ i, P i) = A ∧
      Pairwise (fun i j => Disjoint (P i) (P j)) ∧
      ∀ i, Metric.diam (P i) < Metric.diam A := by
  sorry

end BorsukEightDimensionalCover
