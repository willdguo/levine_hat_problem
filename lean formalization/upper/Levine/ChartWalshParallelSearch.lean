import Levine.ChartWalshKeep
import Levine.ChartWalshSpaces
import Levine.ChartWalshMixed

/-! A branch carries the original frequency masks for graph tests and a
single bit per packed coefficient for price tests. Every genuine dual
word survives in both representations at the selected child. -/

namespace Levine.ChartWalshPrice.Adaptive.Pivot.Parallel

open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus PhysicalChartRanks
open PhysicalCutMasks RankSeven ChartWalsh ArchivePhysical
open private force force_eq add labels sum_eq from Levine.ChartWalshSparse
open private lookupCost lookup_eq from Levine.RankFiveMass
open scoped Classical BigOperators

variable {r : ℕ}

inductive Alternative (r : ℕ) where
  | none
  | minors (xs : List (Minor r))
  | spaces (guard : ℕ → ℕ → Bool)

def Alternative.valid (k : ℕ) : Alternative r → Prop
  | .none => True
  | .minors xs => xs.all (fun v => v.receipt.static (field (r:=r) k)) = true
  | .spaces guard => Spaces.Safe r k guard

def Alternative.test (p : FourSubspaces.Index) (m : State) (i : ℕ) : Alternative r → Bool
  | .none => false
  | .minors xs => xs[i]?.any (fun v => v.blocks p m)
  | .spaces guard => resolved r p m && force (cutMask r p m) (guard i)

def price (r : ℕ) (w : Plan) (p : FourSubspaces.Index) (keep j : ℕ) :=
  w.prices[j]?.any fun c =>
    ready r c && decide (0 ≤ add (lowerAt r c keep) (labels p))

def leaf (w : Plan) (a : Alternative r) (p : FourSubspaces.Index)
    (m : State) (keep j : ℕ) :=
  if j < 256 then price r w p keep j else a.test p m (j/256-1)

def walk (w : Plan) (a : Alternative r) (g : Guide) (p : FourSubspaces.Index) :
    ℕ → State → ℕ → ℕ → Bool
  | 0, m, keep, i => force (readGuide g i) (leaf w a p m keep)
  | n+1, m, keep, i =>
    force (readGuide g i) fun j =>
      if j < 256 ∨ j % 256 = 0 then leaf w a p m keep j else
        (choices p).all fun b =>
          walk w a g p n (branch r (j%256) m b)
            (update r (j%256) keep b) (j/256 + (choices p).idxOf b)

def test (r : ℕ) (w : Plan) (a : Alternative r) (g : Guide) (p : FourSubspaces.Index) :=
  !allowed r w.lower (FourSubspaces.basis p).length ||
    walk w a g p r (start r) (allExceptZero r) p.val

def check (r : ℕ) (w : Plan) (a : Alternative r) (g : Guide) :=
  (List.finRange 67).all (test r w a g)

private theorem reached (patterns : Patterns r) (w : Plan) (a : Alternative r) (g : Guide)
    (T : Submodule Bit (Quotient.Cube (r+4))) (cover : T ⊔ LinearMap.range (Ambient.formal r) = ⊤)
    (p : FourSubspaces.Index) (image : PhysicalFourierBounds.Image T p)
    (n : ℕ) (m : State) (k i : ℕ) (fits : Fits T m) (hk : Hits T k)
    (h : walk w a g p n m k i = true) :
    ∃ u keep j, Fits T u ∧ Hits T keep ∧ leaf w a p u keep j = true := by
  induction n generalizing m k i with
  | zero =>
    rw [walk, force_eq] at h
    exact ⟨m,_,_,fits,hk,h⟩
  | succ n ih =>
    simp only [walk, force_eq] at h
    split at h
    · exact ⟨m,_,_,fits,hk,h⟩
    · obtain ⟨b,hb,child⟩ := split_cover patterns T cover p image fits (readGuide g i % 256)
      exact ih _ _ _ child (update_hits hk child) (List.all_eq_true.mp h b hb)

theorem checked_of_tests {k : ℕ} (rank : Archive.rankTest r k = true)
    (patterns : Patterns r) (w : Plan) (a : Alternative r) (g : Guide)
    (hv : fastValid r k w = true) (valid : a.valid k)
    (ht : ∀ p, test r w a g p = true) :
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
  obtain ⟨u,keep,idx,hu,hk,paid⟩ :=
    reached patterns w a g T full p hp r _ _ _ (initial T) (first T full) search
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
  · cases a with
    | none => contradiction
    | minors xs =>
      rw [Alternative.test] at paid
      rw [Alternative.valid] at valid
      cases e : xs[idx/256-1]? with
      | none => simp [e] at paid
      | some v =>
        rw [e] at paid
        exact (v.excludes patterns image dim hp hu
          (List.all_eq_true.mp valid v (List.mem_of_getElem? e)) paid).elim
    | spaces guard =>
      rw [Alternative.test, Bool.and_eq_true, force_eq] at paid
      rw [Alternative.valid] at valid
      exact valid i j distinct odd image dim _ _
        (represents_of_resolved patterns hp hu paid.1) paid.2 f high

theorem checked {k : ℕ} (rank : Archive.rankTest r k = true)
    (patterns : Patterns r) (w : Plan) (a : Alternative r) (g : Guide)
    (hv : fastValid r k w = true) (valid : a.valid k)
    (ht : check r w a g = true) : Checked (Archive.basis r k) :=
  checked_of_tests rank patterns w a g hv valid
    (fun p => List.all_eq_true.mp ht p (List.mem_finRange p))

end Levine.ChartWalshPrice.Adaptive.Pivot.Parallel
