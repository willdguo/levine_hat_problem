import Levine.ChartWalshTotal
import Levine.ChartWalshParallelSearch

/-! A chart may use a packed table for some images and the branching
search for others. Each image has to pass at least one test. -/

namespace Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle

open Anchor CutSpace Quotient QuotientBridge SpaceCensus PhysicalChartRanks
open PhysicalCutMasks PhysicalCutMasks.Exterior LocalDoubleCut.Grid RankSeven
open ChartWalsh ChartWalsh.Lanes SevenProduct.Packed
open GraphicMinor.Codes (Code)
open private force force_eq labels add sum_eq from Levine.ChartWalshSparse
open private lookupCost lookup_eq from Levine.RankFiveMass
open private reached from Levine.ChartWalshParallelSearch
open scoped Classical BigOperators

variable {r d : ℕ}

def union (rot : List (Move (r+4))) (sc : Scheme d) : List Certificate → ℕ
  | [] => 0
  | c :: cs => result rot sc c ||| union rot sc cs

def covers (rot : List (Move (r+4))) (sc : Scheme d) (cs : List Certificate)
    (p : FourSubspaces.Index) :=
  let mask := tile 5 marker d
  sc.valid r p && ((union rot sc cs &&& mask) == mask)

private theorem used (rot : List (Move (r+4))) (sc : Scheme d) (cs : List Certificate)
    (j : ℕ) (yes : (union rot sc cs).testBit j = true) :
    ∃ c ∈ cs, (result rot sc c).testBit j = true := by
  induction cs with
  | nil => simp [union] at yes
  | cons c cs ih =>
    rw [union, Nat.testBit_or, Bool.or_eq_true] at yes
    rcases yes with yes|yes
    · exact ⟨c,List.mem_cons_self,yes⟩
    obtain ⟨x,m,h⟩ := ih yes
    exact ⟨x,List.mem_cons_of_mem _ m,h⟩

theorem price_of_covers {rot : List (Move (r+4))} (ok : Rotates rot)
    {T : Submodule Bit (Cube (r+4))} (cover : T ⊔ LinearMap.range (Ambient.formal r) = ⊤)
    {p : FourSubspaces.Index} (image : PhysicalFourierBounds.Image T p)
    (sc : Scheme d) (cs : List Certificate) (yes : covers rot sc cs p = true) :
    ∃ c ∈ cs, 0 ≤ ∑ x : T, profit c (encode x.val) := by
  obtain ⟨valid,eq⟩ := Bool.and_eq_true_iff.mp yes
  obtain ⟨i,hi⟩ := index_of_valid image valid
  have high : (tile 5 marker d).testBit (32*i.val+31) = true := by
    have mark := congrArg (fun x : ℕ => x.testBit 31) (tile_digit d marker _ i.isLt (by decide))
    simpa only [digit_bit, decide_eq_true (by decide : 31 < 32), Bool.true_and] using mark
  have read := congrArg (fun x : ℕ => x.testBit (32*i.val+31)) (beq_iff_eq.mp eq)
  dsimp only at read
  rw [Nat.testBit_and,high,Bool.and_true] at read
  obtain ⟨c,hc,bit⟩ := used rot sc cs _ read
  exact ⟨c,hc,nonnegative ok cover image valid i hi c bit⟩

def test (rot : List (Move (r+4))) (w : Plan) (a : Alternative r) (g : Guide)
    (bank : FourSubspaces.Index → Option (Scheme d × List ℕ)) (p : FourSubspaces.Index) :=
  match bank p with
  | none => Parallel.test r w a g p
  | some pair => covers rot pair.1 (pair.2.filterMap (fun i => w.prices[i]?)) p

theorem checked_of_tests {k : ℕ} (rank : Archive.rankTest r k = true)
    (patterns : Patterns r) (w : Plan) (a : Alternative r) (g : Guide)
    (hv : fastValid r k w = true) (valid : a.valid k)
    {rot : List (Move (r+4))} (ok : Rotates rot)
    (bank : FourSubspaces.Index → Option (Scheme d × List ℕ))
    (ht : ∀ p, test rot w a g bank p = true) :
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
  have search : walk w a g p r (start r) (allExceptZero r) p.val = true := by
    have h := ht p
    cases eq : bank p with
    | none =>
      simpa only [test,eq,Parallel.test,admissible,Bool.not_true,Bool.false_or] using h
    | some pair =>
      simp only [test,eq] at h
      obtain ⟨c,mem,paid⟩ := price_of_covers ok full hp pair.1 _ h
      obtain ⟨idx,_,entry⟩ := List.mem_filterMap.mp mem
      exact (rejects_of_sum image dim c _ (ChartPackedColumns.columns_read r k)
        (List.all_eq_true.mp shapes c (List.mem_of_getElem? entry)) paid f high).elim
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

end Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle
