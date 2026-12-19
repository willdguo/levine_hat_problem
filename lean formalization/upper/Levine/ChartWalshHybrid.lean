import Levine.ChartWalshExceptions
import Levine.ChartWalshSingleton

/-! On each admissible syndrome image we may use a branching lower
bound or a complete table followed by checks on the uncovered entries.
Both methods use the same prices and the same proof about the guard. -/

namespace Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Sparse

open Anchor CutSpace Quotient QuotientBridge SpaceCensus PhysicalChartRanks
open PhysicalCutMasks PhysicalCutMasks.Exterior LocalDoubleCut.Grid RankSeven
open ChartWalsh
open private force_eq sum_eq from Levine.ChartWalshSparse
open private lookupCost lookup_eq from Levine.RankFiveMass
open private reached from Levine.ChartWalshParallelSearch
open scoped Classical BigOperators

variable {r d : ℕ}

structure Entry (d : ℕ) where
  scheme : Scheme d
  indices : List ℕ
  address : ℕ → ℕ

def test (rot : List (Move (r+4))) (w : Plan) (guard : ℕ → ℕ → Bool) (g : Guide)
    (bank : FourSubspaces.Index → Option (Entry d)) (p : FourSubspaces.Index) :=
  match bank p with
  | none => Quick.test r w guard g p
  | some e => verify rot e.scheme (e.indices.filterMap (fun i => w.prices[i]?)) guard e.address p

theorem checked_of_tests {k : ℕ} (rank : Archive.rankTest r k = true)
    (patterns : Patterns r) (w : Plan) (guard : ℕ → ℕ → Bool) (g : Guide)
    (hv : fastValid r k w = true) (valid : Spaces.Safe r k guard)
    {rot : List (Move (r+4))} (ok : Rotates rot)
    (bank : FourSubspaces.Index → Option (Entry d))
    (ht : ∀ p, test rot w guard g bank p = true) :
    Checked (Archive.basis r k) := by
  obtain ⟨cost, shapes⟩ := Bool.and_eq_true_iff.mp (valid_of_fast patterns hv)
  have bound := of_decide_eq_true cost
  rw [lookup_eq, ← SpaceCensus.Packed.cost_value] at bound
  have lower : (w.lower : ℤ) ≤ mass (decode (Archive.basis r k)) := by
    rw [PhysicalLeaderMass.packed_mass rank]
    exact_mod_cast bound
  intro n i j distinct odd image f high
  have dim := Archive.dim_of_rank rank
  obtain ⟨p, hp, admissible⟩ := admissible_image distinct odd image dim _ lower high
  let T := Ambient.physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j))
  have full := Ambient.covers i j image dim
  have h := ht p
  cases eq : bank p with
  | some e =>
    simp only [test,eq] at h
    rcases dichotomy ok patterns full hp e.scheme _ guard e.address h with
      ⟨c,mem,paid⟩ | ⟨a,b,repr,accepted⟩
    · obtain ⟨idx,_,entry⟩ := List.mem_filterMap.mp mem
      exact (rejects_of_sum image dim c _ (ChartPackedColumns.columns_read r k)
        (List.all_eq_true.mp shapes c (List.mem_of_getElem? entry)) paid f high).elim
    · exact valid i j distinct odd image dim a b repr accepted f high
  | none =>
    simp only [test,eq,Quick.test,admissible,Bool.not_true,Bool.false_or,Quick.walk_eq] at h
    obtain ⟨u,keep,idx,hu,hk,paid⟩ :=
      reached patterns w (.spaces guard) g T full p hp r _ _ _ (initial T) (first T full) h
    unfold leaf at paid
    split at paid
    · unfold price at paid
      cases e : w.prices[idx]? with
      | none => simp [e] at paid
      | some c =>
        simp only [e, Option.any_some, Bool.and_eq_true, decide_eq_true_eq, sum_eq,
          sumFloors_eq] at paid
        have total := PhysicalFourierBounds.nonnegative_on T full p hp
          (fun x => profit c (Quotient.encode x)) (lowerAt r c keep)
          (fun z => lowerAt_le paid.1 z.val (hk z)) paid.2
        exact (rejects_of_sum image dim c _ (ChartPackedColumns.columns_read r k)
          (List.all_eq_true.mp shapes c (List.mem_of_getElem? e)) total f high).elim
    · rw [Alternative.test, Bool.and_eq_true, force_eq] at paid
      exact valid i j distinct odd image dim _ _
        (represents_of_resolved patterns hp hu paid.1) paid.2 f high

end Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Sparse
