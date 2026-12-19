import Levine.ChartWalshPivot

/-! A leaf cites one price. An internal node supplies the linear form
and the address of its children. Every child is checked even if the
supplied form was constant on all the remaining candidates. -/
namespace Levine.ChartWalshPrice.Adaptive.Pivot

open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus PhysicalChartRanks
open PhysicalCutMasks.Exterior RankSeven ChartWalsh
open private force force_eq add labels sum_eq from Levine.ChartWalshSparse
open private lookupCost lookup_eq from Levine.RankFiveMass
open scoped Classical BigOperators

def pay (r : ℕ) (w : Plan) (p : FourSubspaces.Index) (m : State) (j : ℕ) :=
  w.prices[j]?.any fun c => decide (0 ≤ add (bound r c m) (labels p))

def search (r : ℕ) (w : Plan) (g : Guide) (p : FourSubspaces.Index) :
    ℕ → State → ℕ → Bool
  | 0, m, i => force (readGuide g i) (pay r w p m)
  | n+1, m, i =>
    force (readGuide g i) fun j =>
      if j < 256 then pay r w p m j else
        (choices p).all fun a =>
          search r w g p n (branch r (j%256) m a) (j/256 + (choices p).idxOf a)

def test (r : ℕ) (w : Plan) (g : Guide) (p : FourSubspaces.Index) :=
  !allowed r w.lower (FourSubspaces.basis p).length ||
    search r w g p r (start r) p.val

def check (r : ℕ) (w : Plan) (g : Guide) :=
  (List.finRange 67).all (test r w g)

private theorem pays_at {r w p m j} (h : pay r w p m j = true) :
    ∃ c ∈ w.prices, 0 ≤ ∑ s ∈ Spectrum.syndromes p, bound r c m s := by
  unfold pay at h
  cases e : w.prices[j]? with
  | none => simp [e] at h
  | some c =>
    refine ⟨c,List.mem_of_getElem? e,?_⟩
    simpa only [e, Option.any_some, decide_eq_true_eq, sum_eq, sumFloors_eq] using h

theorem sound {r : ℕ} (patterns : Patterns r) (w : Plan) (g : Guide)
    (T : Submodule Bit (Quotient.Cube (r+4))) (cover : T ⊔ LinearMap.range (Ambient.formal r) = ⊤)
    (p : FourSubspaces.Index) (image : PhysicalFourierBounds.Image T p)
    (n : ℕ) (m : State) (i : ℕ) (fits : Fits T m)
    (h : search r w g p n m i = true) :
    ∃ c ∈ w.prices, 0 ≤ ∑ x : T, profit c (Quotient.encode x.val) := by
  have leaf {u : State} {j : ℕ} (hu : Fits T u) (ok : pay r w p u j = true) :
      ∃ c ∈ w.prices, 0 ≤ ∑ x : T, profit c (Quotient.encode x.val) := by
    obtain ⟨c,hc,hp⟩ := pays_at ok
    refine ⟨c,hc,?_⟩
    exact PhysicalFourierBounds.nonnegative_on T cover p image
      (fun x => profit c (Quotient.encode x)) (bound r c u) (bound_le T cover hu c) hp
  induction n generalizing m i with
  | zero =>
    rw [search, force_eq] at h
    exact leaf fits h
  | succ n ih =>
    simp only [search, force_eq] at h
    split at h
    · exact leaf fits h
    · obtain ⟨a,ha,child⟩ := split_cover patterns T cover p image fits (readGuide g i % 256)
      exact ih _ _ child (List.all_eq_true.mp h a ha)

theorem checked_of_tests {r k : ℕ} (rank : Archive.rankTest r k = true)
    (patterns : Patterns r) (w : Plan) (g : Guide)
    (hv : fastValid r k w = true) (ht : ∀ p, test r w g p = true) :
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
  have search := ht p
  simp only [test, admissible, Bool.not_true, Bool.false_or] at search
  let T := Ambient.physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j))
  have full := Ambient.covers i j image dim
  obtain ⟨c,mem,total⟩ := sound patterns w g T full p hp r _ _ (initial T) search
  exact (rejects_of_sum image dim c _ (ChartPackedColumns.columns_read r k)
    (List.all_eq_true.mp shapes c mem) total f high).elim

theorem checked {r k : ℕ} (rank : Archive.rankTest r k = true)
    (patterns : Patterns r) (w : Plan) (g : Guide)
    (hv : fastValid r k w = true) (ht : check r w g = true) :
    Checked (Archive.basis r k) :=
  checked_of_tests rank patterns w g hv (fun p => List.all_eq_true.mp ht p (List.mem_finRange p))

end Levine.ChartWalshPrice.Adaptive.Pivot
