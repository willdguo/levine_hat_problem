import Levine.LocalDoubleFullMasks
import Levine.LocalDoubleFullGather
import Levine.ChartWalshStarSearch

/-! A parallel check of the full four-dimensional syndrome image. The
packed price tests share one address with the column tests. Individual
checks are necessary only on the remaining bits. -/

namespace Levine.LocalDoubleCut.Full

open Anchor CutSpace QuotientBridge SpaceCensus RankSeven LocalDoubleCut.Grid
open PhysicalCutMasks ChartWalshPrice.Adaptive ChartWalshPrice.Adaptive.Pivot.Parallel
open Bundle Bundle.Sparse
open GraphicMinor.Codes (Code vector fromNat)
open private used from Levine.ChartWalshCombined
open private force force_eq from Levine.ChartWalshSparse

private def scan (f : ℕ → Bool) : ℕ → ℕ → ℕ → Bool
  | 0,x,z => z == 0 || f x
  | d+1,x,z => z == 0 ||
    (scan f d x (z % 2^(2^d)) && scan f d (x+2^d) (z >>> (2^d)))

private theorem scan_sound (f : ℕ → Bool) (d x z : ℕ) (ok : scan f d x z = true)
    (j : ℕ) (hj : j < 2^d) (bit : z.testBit j = true) : f (x+j) = true := by
  induction d generalizing x z j with
  | zero =>
    have zero : j = 0 := by omega
    rw [zero,Nat.add_zero]
    rw [scan,Bool.or_eq_true,beq_iff_eq] at ok
    rcases ok with rfl|yes
    · simp at bit
    exact yes
  | succ d ih =>
    rw [scan,Bool.or_eq_true,beq_iff_eq,Bool.and_eq_true] at ok
    rcases ok with rfl|⟨low,high⟩
    · simp at bit
    rw [pow_succ] at hj
    by_cases h : j < 2^d
    · apply ih _ _ low j h
      rw [Nat.testBit_mod_two_pow,decide_eq_true h,Bool.true_and,bit]
    · rw [show x+j = x+2^d+(j-2^d) by omega]
      apply ih _ _ high _ (by omega)
      rw [Nat.testBit_shiftRight,show 2^d+(j-2^d) = j by omega,bit]

variable {d k : ℕ}

def remaining (rot : List (Move (4+4))) (t : Table 4 d) (e : Entry d) (w : Plan) :=
  let prices := e.indices.filterMap (fun i => w.prices[i]?)
  let paid := gather d (Bundle.union rot e.scheme prices)
  permitted t ^^^ (permitted t &&& paid)

def test (rot : List (Move (4+4))) (k : ℕ) (t : Table 4 d) (e : Entry d) (w : Plan)
    (guard : ℕ → ℕ → Bool) (p : FourSubspaces.Index) :=
  t.valid k e.scheme.basis && e.scheme.valid 4 p &&
    scan (fun a => force (Basic.reduced 4 e.scheme (fromNat d a)) (guard (e.address a)))
      d 0 (remaining rot t e w)

theorem resolved {rot : List (Move (4+4))} (ok : Rotates (r:=4) rot)
    (patterns : Patterns 4) (t : Table 4 d) (e : Entry d) (w : Plan)
    (guard : ℕ → ℕ → Bool) (p : FourSubspaces.Index)
    (yes : test rot k t e w guard p = true) : Star.Resolved 4 k w guard p := by
  intro n i j distinct _ chart rank T image
  obtain ⟨inputs,checks⟩ := Bool.and_eq_true_iff.mp yes
  obtain ⟨tv,sv⟩ := Bool.and_eq_true_iff.mp inputs
  obtain ⟨x,hx⟩ := index_of_valid image sv
  have full := Ambient.covers i j chart rank
  have live := permitted_of_model tv hx chart rank distinct
  let cs := e.indices.filterMap (fun i => w.prices[i]?)
  cases hit : (Bundle.union rot e.scheme cs).testBit (32*x.val+31) with
  | true =>
    obtain ⟨c,hc,h⟩ := used rot e.scheme cs _ hit
    obtain ⟨a,_,mem⟩ := List.mem_filterMap.mp hc
    exact Or.inl ⟨c,List.mem_of_getElem? mem,nonnegative ok full image sv x hx c h⟩
  | false =>
    refine Or.inr ⟨e.address x.val,maskAt 4 e.scheme x,
      maskAt_iff patterns full image sv x hx,?_⟩
    have bit : (remaining rot t e w).testBit x.val = true := by
      rw [remaining,Nat.testBit_xor,Nat.testBit_and,gather_bit,live]
      change (true ^^ (true && (Bundle.union rot e.scheme cs).testBit (32*x.val+31))) = true
      rw [hit]
      rfl
    have checked := scan_sound _ _ _ _ checks x.val x.isLt bit
    simpa only [Nat.zero_add,force_eq,Basic.reduced_eq patterns,
      show fromNat d x.val = x from Fin.ext (Nat.mod_eq_of_lt x.isLt)] using checked

end Levine.LocalDoubleCut.Full
