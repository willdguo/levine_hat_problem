import Levine.ChartWalshPageBound
import Levine.GraphSpanKernelRoots

/-! A proof for every page gives one price for the particular lift
of any admissible cut space, even when no one price works everywhere. -/

namespace Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Pages

open Anchor Quotient QuotientBridge GraphicMinor RankSeven RankSeven.Ambient
open PhysicalCutMasks.Exterior LocalDoubleCut.Grid SevenProduct.Packed
open ChartWalsh ChartWalsh.Lanes GraphCutSpan.Kernel
open GraphicMinor.Codes (Code fromNat)
open scoped Classical BigOperators

variable {d e D b r : ℕ}

def union (r : ℕ) (rot : List (Move (e+4))) (layout : Pages.Layout D d)
    (sc : Scheme D) (y : Code b) : List Certificate → ℕ
  | [] => 0
  | c :: cs => result r rot layout sc y c ||| union r rot layout sc y cs

private theorem used (r : ℕ) (rot : List (Move (e+4))) (layout : Pages.Layout D d)
    (sc : Scheme D) (y : Code b) (cs : List Certificate)
    (j : ℕ) (yes : (union r rot layout sc y cs).testBit j = true) :
    ∃ c ∈ cs, (result r rot layout sc y c).testBit j = true := by
  induction cs with
  | nil => simp [union] at yes
  | cons c cs ih =>
    rw [union, Nat.testBit_or, Bool.or_eq_true] at yes
    rcases yes with yes|yes
    · exact ⟨c,List.mem_cons_self,yes⟩
    obtain ⟨x,m,h⟩ := ih yes
    exact ⟨x,List.mem_cons_of_mem _ m,h⟩

def test (r b : ℕ) (rot : List (Move (e+4))) (layout : Pages.Layout D d)
    (sc : Scheme D) (w : Plan) (bank : ℕ → List ℕ) (j : ℕ) :=
  let cs := (bank j).filterMap (fun i => w.prices[i]?)
  let mask := tile 5 marker d
  (union r rot layout sc (fromNat b j) cs &&& mask) == mask

def Pays (r : ℕ) (w : Plan) (p : FourSubspaces.Index) : Prop :=
  ∀ T : Submodule Bit (Cube (r+4)), T ⊔ LinearMap.range (formal r) = ⊤ →
    PhysicalFourierBounds.Image T p →
    ∃ c ∈ w.prices, 0 ≤ ∑ x : T, profit c (encode x.val)

theorem pays {rot : List (Move (e+4))} (ok : Rotates rot)
    (layout : Pages.Layout D d) (sc : Scheme D) (w : Plan) (bank : ℕ → List ℕ)
    {p : FourSubspaces.Index} (schemeOk : sc.valid r p = true)
    (validPage : valid r e b layout sc = true)
    (yes : Segment (test r b rot layout sc w bank) 0 (2^b)) :
    Pays r w p := by
  intro T cover image
  obtain ⟨i,hi⟩ := index_of_valid image schemeOk
  let y := layout.high b i
  let x := layout.low i
  have here := yes y.val (Nat.zero_le _) y.isLt
  unfold test at here
  dsimp only at here
  have ey : fromNat b y.val = y := Fin.ext (Nat.mod_eq_of_lt y.isLt)
  rw [ey] at here
  have high : (tile 5 marker d).testBit (32*x.val+31) = true := by
    have mark := congrArg (fun z : ℕ => z.testBit 31) (tile_digit d marker _ x.isLt (by decide))
    simpa only [digit_bit, decide_eq_true (by decide : 31 < 32), Bool.true_and] using mark
  have read := congrArg (fun z : ℕ => z.testBit (32*x.val+31)) (beq_iff_eq.mp here)
  dsimp only at read
  rw [Nat.testBit_and,high,Bool.and_true] at read
  obtain ⟨c,hc,hit⟩ := used r rot layout sc y _ _ read
  obtain ⟨_,_,entry⟩ := List.mem_filterMap.mp hc
  exact ⟨c,List.mem_of_getElem? entry,nonnegative ok cover image schemeOk validPage i hi c hit⟩

end Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Pages
