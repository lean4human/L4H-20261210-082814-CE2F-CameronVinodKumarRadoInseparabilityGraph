import Mathlib

open Set TopologicalSpace
open scoped SimpleGraph

/-- The binary presentation of the Rado graph on the natural numbers. -/
def CameronVinodKumarRemark109.binaryRado : SimpleGraph ℕ where
  Adj x y := (x < y ∧ y.testBit x = true) ∨ (y < x ∧ x.testBit y = true)
  symm := ⟨fun _ _ h => h.symm⟩
  loopless := ⟨fun x h => h.elim (fun h => Nat.lt_irrefl x h.1) (fun h => Nat.lt_irrefl x h.1)⟩

/-- Adjacency of distinct points means every pair of their neighbourhoods meets. -/
def CameronVinodKumarRemark109.inseparabilityGraph {X : Type*}
    (t : TopologicalSpace X) : SimpleGraph X where
  Adj x y := x ≠ y ∧ ∀ U ∈ @nhds X t x, ∀ V ∈ @nhds X t y, (U ∩ V).Nonempty
  symm := by
    constructor
    intro x y h
    refine ⟨h.1.symm, fun U hU V hV => ?_⟩
    simpa only [Set.inter_comm V U] using h.2 V hV U hU
  loopless := ⟨fun _ h => h.1 rfl⟩

/-- Cameron and Vinod Kumar, Remark 10.9. -/
def wishpool_target_prop : Prop :=
  ∃ t : TopologicalSpace ℕ,
    Nonempty (CameronVinodKumarRemark109.inseparabilityGraph t ≃g
      CameronVinodKumarRemark109.binaryRado)
