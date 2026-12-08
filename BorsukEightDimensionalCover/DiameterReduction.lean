module

public import BorsukEightDimensionalCover.Partition

/-! # Every part has strictly smaller diameter, so `b(8) ≤ 86` -/

public section

namespace BorsukEightDimensionalCover

/-- The 86 parts of `borsuk_partition` each have diameter strictly less than the original set,
because the squared-diameter factor `599677 / 600000` is below one. -/
theorem borsuk_partition_diam_lt
    (A : Set (EuclideanSpace ℝ (Fin 8))) (hb : Bornology.IsBounded A)
    (hpos : 0 < Metric.diam A) :
    ∃ P : Fin 86 → Set (EuclideanSpace ℝ (Fin 8)), (⋃ i, P i) = A ∧
      Pairwise (fun i j => Disjoint (P i) (P j)) ∧
      ∀ i, Metric.diam (P i) < Metric.diam A := by
  obtain ⟨P, hU, hdisj, hle⟩ := borsuk_partition A hb hpos
  refine ⟨P, hU, hdisj, fun i => ?_⟩
  by_contra h
  have hge : Metric.diam A ^ 2 ≤ Metric.diam (P i) ^ 2 :=
    pow_le_pow_left₀ hpos.le (not_lt.mp h) 2
  have hsq : 0 < Metric.diam A ^ 2 := pow_pos hpos 2
  linarith [hle i]

end BorsukEightDimensionalCover
