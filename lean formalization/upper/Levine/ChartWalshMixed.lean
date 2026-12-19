import Levine.ChartWalshPivotMinor
import Levine.ChartWalshPivotSearch

/-! Some lifts fail all the proposed price inequalities. For those
lifts the certificate may instead exhibit a forbidden graphic minor.
The argument applies to every physical graph realizing the quotient. -/
namespace Levine.ChartWalshPrice.Adaptive.Pivot.Mixed

open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus PhysicalChartRanks
open PhysicalCutMasks RankSeven ChartWalsh
open private force force_eq from Levine.ChartWalshSparse
open private pays_at from Levine.ChartWalshPivotSearch
open private lookupCost lookup_eq from Levine.RankFiveMass
open scoped Classical BigOperators

variable {r : ℕ}

/-- Small entries name prices. A positive multiple of 256 names a
minor. The remaining entries encode a nonzero normal and child block. -/
def leaf (w : Plan) (xs : List (Minor r)) (p : FourSubspaces.Index) (m : State) (j : ℕ) :=
  if j < 256 then pay r w p m j else xs[j/256-1]?.any (fun v => v.blocks p m)

def walk (w : Plan) (xs : List (Minor r)) (g : Guide) (p : FourSubspaces.Index) :
    ℕ → State → ℕ → Bool
  | 0, m, i => force (readGuide g i) (leaf w xs p m)
  | n+1, m, i =>
    force (readGuide g i) fun j =>
      if j < 256 ∨ j % 256 = 0 then leaf w xs p m j else
        (choices p).all fun a =>
          walk w xs g p n (branch r (j%256) m a) (j/256 + (choices p).idxOf a)

def test (w : Plan) (xs : List (Minor r)) (g : Guide) (p : FourSubspaces.Index) :=
  !allowed r w.lower (FourSubspaces.basis p).length ||
    walk w xs g p r (start r) p.val

def check (w : Plan) (xs : List (Minor r)) (g : Guide) :=
  (List.finRange 67).all (test w xs g)

private theorem reached (patterns : Patterns r) (w : Plan) (xs : List (Minor r)) (g : Guide)
    (T : Submodule Bit (Quotient.Cube (r+4))) (cover : T ⊔ LinearMap.range (Ambient.formal r) = ⊤)
    (p : FourSubspaces.Index) (image : PhysicalFourierBounds.Image T p)
    (n : ℕ) (m : State) (i : ℕ) (fits : Fits T m)
    (h : walk w xs g p n m i = true) :
    ∃ u j, Fits T u ∧ leaf w xs p u j = true := by
  induction n generalizing m i with
  | zero =>
    rw [walk, force_eq] at h
    exact ⟨m,_,fits,h⟩
  | succ n ih =>
    simp only [walk, force_eq] at h
    split at h
    · exact ⟨m,_,fits,h⟩
    · obtain ⟨a,ha,child⟩ := split_cover patterns T cover p image fits (readGuide g i % 256)
      exact ih _ _ child (List.all_eq_true.mp h a ha)

theorem checked_of_tests {k : ℕ} (rank : Archive.rankTest r k = true)
    (patterns : Patterns r) (w : Plan) (xs : List (Minor r)) (g : Guide)
    (hv : fastValid r k w = true)
    (valid : ∀ v ∈ xs, v.receipt.static (field (r:=r) k) = true)
    (ht : ∀ p, test w xs g p = true) :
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
  obtain ⟨u,idx,hu,paid⟩ := reached patterns w xs g T full p hp r _ _ (initial T) search
  unfold leaf at paid
  split at paid
  · obtain ⟨c,mem,h⟩ := pays_at paid
    have total := PhysicalFourierBounds.nonnegative_on T full p hp
      (fun x => profit c (Quotient.encode x)) (Pivot.bound r c u) (bound_le T full hu c) h
    exact (rejects_of_sum image dim c _ (ChartPackedColumns.columns_read r k)
      (List.all_eq_true.mp shapes c mem) total f high).elim
  · cases e : xs[idx/256-1]? with
    | none => simp [e] at paid
    | some v =>
      rw [e] at paid
      exact (v.excludes patterns image dim hp hu (valid v (List.mem_of_getElem? e)) paid).elim

theorem checked {k : ℕ} (rank : Archive.rankTest r k = true)
    (patterns : Patterns r) (w : Plan) (xs : List (Minor r)) (g : Guide)
    (hv : fastValid r k w = true)
    (valid : xs.all (fun v => v.receipt.static (field (r:=r) k)) = true)
    (ht : check w xs g = true) :
    Checked (Archive.basis r k) :=
  checked_of_tests rank patterns w xs g hv (List.all_eq_true.mp valid)
    (fun p => List.all_eq_true.mp ht p (List.mem_finRange p))

end Levine.ChartWalshPrice.Adaptive.Pivot.Mixed
