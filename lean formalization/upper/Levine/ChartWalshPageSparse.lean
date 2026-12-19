import Levine.ChartWalshPageCoverage
import Levine.ChartWalshExceptions

/-! Handle a missed price on a page. The inverse address check on unit
vectors recovers the original lift index for any page and column.
Every missing bit must pass the guard on the corresponding cut space. -/

namespace Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Pages

open Anchor Quotient QuotientBridge RankSeven RankSeven.Ambient RankEight.Fourier
open PhysicalCutMasks PhysicalCutMasks.Exterior LocalDoubleCut.Grid
open GraphicMinor.Codes (Code unit vector xor fromNat)
open ChartWalsh ChartWalsh.Lanes SevenProduct.Packed GraphCutSpan.Kernel
open private force force_eq from Levine.ChartWalshSparse
open private scan scan_sound from Levine.LocalDoubleGridTest
open private used from Levine.ChartWalshPageCoverage
open scoped Classical BigOperators

variable {r e d b D : ℕ}

def Layout.invertible (l : Layout D d) :=
  (List.finRange D).all fun i =>
    perm l.moves.reverse (perm l.moves (unit i)) == unit i

def Layout.restore (l : Layout D d) (page col : ℕ) :=
  perm l.moves.reverse (fromNat D (col + 2^d * page))

theorem Layout.restore_eq (l : Layout D d) (hd : D = d+b)
    (ok : l.invertible = true) (i : Code D) :
    l.restore (l.high b i).val (l.low i).val = i := by
  let z := perm l.moves i
  have h : z.val >>> d < 2^b := by
    rw [Nat.shiftRight_eq_div_pow, Nat.div_lt_iff_lt_mul (by positivity), Nat.mul_comm, ← pow_add,
      ← hd]
    exact z.isLt
  have eq : (l.low i).val + 2^d * (l.high b i).val = z.val := by
    change z.val % 2^d + 2^d * ((z.val >>> d) % 2^b) = z.val
    rw [Nat.mod_eq_of_lt h, Nat.shiftRight_eq_div_pow, Nat.mod_add_div]
  have norm : fromNat D z.val = z := Fin.ext (Nat.mod_eq_of_lt z.isLt)
  rw [Layout.restore, eq, norm]
  apply equal_of_unit (fun x : Code D => perm l.moves.reverse (perm l.moves x)) (fun x => x)
  · intro x y
    rw [perm_xor, perm_xor]
  · intro x y
    rfl
  · intro j
    exact beq_iff_eq.mp (List.all_eq_true.mp ok j (List.mem_finRange j))

def inspect (r : ℕ) (l : Layout D d) (sc : Scheme D)
    (guard : ℕ → ℕ → Bool) (addr : ℕ → ℕ → ℕ) (y x : ℕ) :=
  force (maskAt r sc (l.restore y x)) (guard (addr y x))

def checkOrGuard (r b : ℕ) (rot : List (Move (e+4))) (l : Layout D d)
    (sc : Scheme D) (w : Plan) (bank : ℕ → List ℕ)
    (guard : ℕ → ℕ → Bool) (addr : ℕ → ℕ → ℕ) (y : ℕ) :=
  let cs := (bank y).filterMap (fun i => w.prices[i]?)
  let bits := tile 5 marker d
  scan (inspect r l sc guard addr y) d 0
    (bits ^^^ (Pages.union r rot l sc (fromNat b y) cs &&& bits))

def Covered (r : ℕ) (w : Plan) (guard : ℕ → ℕ → Bool) (p : FourSubspaces.Index) : Prop :=
  ∀ T : Submodule Bit (Cube (r+4)), T ⊔ LinearMap.range (formal r) = ⊤ →
    PhysicalFourierBounds.Image T p →
    (∃ c ∈ w.prices, 0 ≤ ∑ x : T, profit c (encode x.val)) ∨
    ∃ a m, (∀ x : Cells r, m.testBit x.val = true ↔ vector x ∈ T) ∧ guard a m = true

theorem covered {rot : List (Move (e+4))} (ok : Rotates rot) (patterns : Patterns r)
    (l : Layout D d) (sc : Scheme D) (w : Plan) (bank : ℕ → List ℕ)
    (guard : ℕ → ℕ → Bool) (addr : ℕ → ℕ → ℕ)
    {p : FourSubspaces.Index} (schemeOk : sc.valid r p = true)
    (validPage : valid r e b l sc = true) (hd : D = d+b) (inv : l.invertible = true)
    (yes : Segment (checkOrGuard r b rot l sc w bank guard addr) 0 (2^b)) :
    Covered r w guard p := by
  intro T cover image
  obtain ⟨i,hi⟩ := index_of_valid image schemeOk
  let y := l.high b i
  let x := l.low i
  have here := yes y.val (Nat.zero_le _) y.isLt
  unfold checkOrGuard at here
  dsimp only at here
  have ey : fromNat b y.val = y := Fin.ext (Nat.mod_eq_of_lt y.isLt)
  rw [ey] at here
  let cs := (bank y.val).filterMap (fun j => w.prices[j]?)
  cases hit : (Pages.union r rot l sc y cs).testBit (32*x.val+31) with
  | true =>
    obtain ⟨c,hc,yes⟩ := used r rot l sc y cs _ hit
    obtain ⟨_,_,entry⟩ := List.mem_filterMap.mp hc
    exact Or.inl ⟨c,List.mem_of_getElem? entry,nonnegative ok cover image schemeOk validPage i hi c yes⟩
  | false =>
    refine Or.inr ⟨addr y.val x.val, maskAt r sc i,
      maskAt_iff patterns cover image schemeOk i hi, ?_⟩
    have high : (tile 5 marker d).testBit (32*x.val+31) = true := by
      have mark := congrArg (fun z : ℕ => z.testBit 31) (tile_digit d marker _ x.isLt (by decide))
      simpa only [digit_bit, decide_eq_true (by decide : 31 < 32), Bool.true_and] using mark
    have good := scan_sound _ _ _ _ here x.val x.isLt (by
      rw [Nat.testBit_xor, Nat.testBit_and, high]
      change (true ^^ ((Pages.union r rot l sc y cs).testBit (32*x.val+31) && true)) = true
      rw [hit]; rfl)
    have back : l.restore y.val x.val = i := l.restore_eq hd inv i
    simpa only [Nat.zero_add, inspect, force_eq, back] using good

end Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Pages
