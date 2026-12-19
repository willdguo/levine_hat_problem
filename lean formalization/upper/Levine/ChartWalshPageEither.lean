import Levine.ChartWalshPageSparse
import Levine.ChartWalshHybrid

/-! An image can be certified independently by its page proof. The other
images keep the price and graph tests used by the smaller charts. -/

namespace Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Pages

open Anchor CutSpace Quotient QuotientBridge SpaceCensus PhysicalChartRanks
open PhysicalCutMasks PhysicalCutMasks.Exterior LocalDoubleCut.Grid RankSeven
open ChartWalsh GraphCutSpan.Kernel
open private force_eq sum_eq from Levine.ChartWalshSparse
open private lookupCost lookup_eq from Levine.RankFiveMass
open private reached from Levine.ChartWalshParallelSearch
open scoped Classical BigOperators

variable {r d : ℕ}

theorem checked_of_cover {k : ℕ} (rank : Archive.rankTest r k = true)
    (patterns : Patterns r) (w : Plan) (guard : ℕ → ℕ → Bool) (g : Guide)
    (hv : fastValid r k w = true) (valid : Spaces.Safe r k guard)
    {rot : List (Move (r+4))} (ok : Rotates rot)
    (bank : FourSubspaces.Index → Option (Sparse.Entry d))
    (proper : ∀ p : FourSubspaces.Index, p.val < 66 → Sparse.test rot w guard g bank p = true)
    (last : Covered r w guard 66) :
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
  have excludes (c : Certificate) (hc : c ∈ w.prices)
      (total : 0 ≤ ∑ x : T, profit c (encode x.val)) : False :=
    rejects_of_sum image dim c _ (ChartPackedColumns.columns_read r k)
      (List.all_eq_true.mp shapes c hc) total f high
  by_cases small : p.val < 66
  · have h := proper p small
    cases eq : bank p with
    | some e =>
      simp only [Sparse.test,eq] at h
      rcases Sparse.dichotomy ok patterns full hp e.scheme _ guard e.address h with
        ⟨c,mem,paid⟩ | ⟨a,b,repr,accepted⟩
      · obtain ⟨_,_,entry⟩ := List.mem_filterMap.mp mem
        exact (excludes c (List.mem_of_getElem? entry) paid).elim
      · exact valid i j distinct odd image dim a b repr accepted f high
    | none =>
      simp only [Sparse.test,eq,Quick.test,admissible,Bool.not_true,Bool.false_or,Quick.walk_eq] at h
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
          exact (excludes c (List.mem_of_getElem? e) total).elim
      · rw [Alternative.test, Bool.and_eq_true, force_eq] at paid
        exact valid i j distinct odd image dim _ _
          (represents_of_resolved patterns hp hu paid.1) paid.2 f high
  · have eq : p = 66 := by
      apply Fin.ext
      change p.val = 66
      omega
    rw [eq] at hp
    rcases last T full hp with ⟨c,hc,paid⟩ | ⟨a,b,repr,accepted⟩
    · exact (excludes c hc paid).elim
    · exact valid i j distinct odd image dim a b repr accepted f high

end Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Pages
