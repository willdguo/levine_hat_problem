import Levine.ChartWalshResolved
import Levine.ChartWalshPivotSearch

/-! A price tree can hand an individual cut space to any checker
with a soundness theorem. The checker receives a hint and the actual
cut mask. A wrong hint cannot omit a branch of the tree. -/
namespace Levine.ChartWalshPrice.Adaptive.Pivot.Spaces

open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus PhysicalChartRanks
open PhysicalCutMasks RankSeven ChartWalsh ArchivePhysical
open private force force_eq from Levine.ChartWalshSparse
open private pays_at from Levine.ChartWalshPivotSearch
open private lookupCost lookup_eq from Levine.RankFiveMass
open scoped Classical BigOperators

variable {r : ℕ}

/-- Every high graph that passes the mask test must have a listed
orientation. Apart from the cut mask, the first input to the test is
arbitrary. In particular it may be a pointer into a table. -/
def Safe (r k : ℕ) (guard : ℕ → ℕ → Bool) : Prop :=
  ∀ {n : ℕ} (i j : Point → Fin n), (∀ v, i v ≠ j v) → IsOdd i j →
    LinearMap.range (projected i j) = decode (Archive.basis r k) →
    Module.finrank Bit (decode (Archive.basis r k)) = r →
    ∀ a b, Represents r k b i j → guard a b = true →
    ∀ f : Word n → Four →ₗ[Bit] Bit, GraphRelabel.High i j f → VisibleCensus.Listed i j

def leaf (r : ℕ) (w : Plan) (guard : ℕ → ℕ → Bool)
    (p : FourSubspaces.Index) (m : State) (j : ℕ) :=
  if j < 256 then pay r w p m j else
    resolved r p m && force (cutMask r p m) (guard (j/256-1))

def walk (r : ℕ) (w : Plan) (guard : ℕ → ℕ → Bool) (g : Guide) (p : FourSubspaces.Index) :
    ℕ → State → ℕ → Bool
  | 0, m, i => force (readGuide g i) (leaf r w guard p m)
  | n+1, m, i =>
    force (readGuide g i) fun j =>
      if j < 256 ∨ j % 256 = 0 then leaf r w guard p m j else
        (choices p).all fun a =>
          walk r w guard g p n (branch r (j%256) m a) (j/256 + (choices p).idxOf a)

def test (r : ℕ) (w : Plan) (guard : ℕ → ℕ → Bool) (g : Guide) (p : FourSubspaces.Index) :=
  !allowed r w.lower (FourSubspaces.basis p).length ||
    walk r w guard g p r (start r) p.val

def check (r : ℕ) (w : Plan) (guard : ℕ → ℕ → Bool) (g : Guide) :=
  (List.finRange 67).all (test r w guard g)

private theorem reached (patterns : Patterns r) (w : Plan) (guard : ℕ → ℕ → Bool) (g : Guide)
    (T : Submodule Bit (Quotient.Cube (r+4))) (cover : T ⊔ LinearMap.range (Ambient.formal r) = ⊤)
    (p : FourSubspaces.Index) (image : PhysicalFourierBounds.Image T p)
    (n : ℕ) (m : State) (i : ℕ) (fits : Fits T m)
    (h : walk r w guard g p n m i = true) :
    ∃ u j, Fits T u ∧ leaf r w guard p u j = true := by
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
    (patterns : Patterns r) (w : Plan) (guard : ℕ → ℕ → Bool) (g : Guide)
    (hv : fastValid r k w = true)
    (safe : Safe r k guard)
    (ht : ∀ p, test r w guard g p = true) :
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
  obtain ⟨u,idx,hu,paid⟩ := reached patterns w guard g T full p hp r _ _ (initial T) search
  unfold leaf at paid
  split at paid
  · obtain ⟨c,mem,h⟩ := pays_at paid
    have total := PhysicalFourierBounds.nonnegative_on T full p hp
      (fun x => profit c (Quotient.encode x)) (Pivot.bound r c u) (bound_le T full hu c) h
    exact (rejects_of_sum image dim c _ (ChartPackedColumns.columns_read r k)
      (List.all_eq_true.mp shapes c mem) total f high).elim
  · rw [Bool.and_eq_true, force_eq] at paid
    exact safe i j distinct odd image dim _ _
      (represents_of_resolved patterns hp hu paid.1) paid.2 f high

theorem checked {k : ℕ} (rank : Archive.rankTest r k = true)
    (patterns : Patterns r) (w : Plan) (guard : ℕ → ℕ → Bool) (g : Guide)
    (hv : fastValid r k w = true)
    (safe : Safe r k guard)
    (ht : check r w guard g = true) :
    Checked (Archive.basis r k) :=
  checked_of_tests rank patterns w guard g hv safe
    (fun p => List.all_eq_true.mp ht p (List.mem_finRange p))

end Levine.ChartWalshPrice.Adaptive.Pivot.Spaces
