import Levine.LowUnsignedNormalized
import Levine.LowSigned
import Levine.LowUnsignedPriceMachine
import Levine.LowUnsignedWindow

/-! The crossing mask of a visible word is the exclusive-or of its
selected stars. Each edge has exactly two endpoints, so its bit survives
precisely when the two observed hats disagree. This evaluates a whole
word using one integer operation per selected star. -/
namespace Levine.LowUnsigned
open Anchor CutSpace LowSigned Finset
open private encode_lt from Levine.Quotient.RankOne
open scoped BigOperators
set_option maxHeartbeats 2400000

private theorem bits_lt {k : ℕ} (f : Fin k → Bool) : bits f < 2^k := by
  have eq : bits f = Quotient.encode (fun t => if f t then (1:Bit) else 0) := by
    simp only [bits,Quotient.encode,List.sum_ofFn]
    apply Finset.sum_congr rfl
    intro t _
    by_cases h : f t=true <;> simp [h]
  rw [eq]
  exact encode_lt _

private def selectedStars (x : ℕ) (s : List (ℕ × ℕ)) :=
  s.foldr (fun p tail => if x.testBit p.2 then p.1 ^^^ tail else tail) 0

private theorem bit_selected (x j : ℕ) (s : List (ℕ × ℕ)) :
    (selectedStars x s).testBit j =
      (((s.filter (fun p => p.1.testBit j)).map Prod.snd).map (fun k => x.testBit k)).foldr Bool.xor false := by
  induction s with
  | nil => simp [selectedStars]
  | cons p s ih =>
    change (if x.testBit p.2 then p.1 ^^^ selectedStars x s else selectedStars x s).testBit j = _
    cases hx : x.testBit p.2 <;> cases hj : p.1.testBit j <;>
      simp [hx, hj, Nat.testBit_xor, ih]

private theorem cut_selected (L : Layout) (s : List ℕ) (sh : ShapeFacts L s) (x : ℕ) :
    L.cutAt x = (selectedStars x s.zipIdx) % 32768 := by
  apply Nat.eq_of_testBit_eq
  intro j
  change (L.cutAt x).testBit j = (selectedStars x s.zipIdx % 2^15).testBit j
  rw [Nat.testBit_mod_two_pow]
  by_cases b : j < 15
  · let u : Fin 15 := ⟨j,b⟩
    have hit := sh.endpoints u
    change (s.zipIdx.filter (fun p => p.1.testBit j)).map Prod.snd = _ at hit
    rw [bit_selected, hit]
    simp only [b, decide_true, Bool.true_and, List.map_cons, List.map_nil, List.foldr_cons,
      List.foldr_nil, Bool.xor_false]
    change ((bits (fun u : Fin 15 => x.testBit (L.hat L.first u).val != x.testBit (L.hat L.second u).val)).testBit u.val) = _
    rw [bits_read]
  · have h : L.cutAt x < 2^15 := bits_lt _
    rw [Nat.testBit_lt_two_pow (h.trans_le (Nat.pow_le_pow_right (by decide) (by omega : 15≤j)))]
    simp [b]

def starBudget (r : Fin 5732) : Bool :=
  if paid r then
    let L := layout r
    let s := (canonical r).zipIdx
    let w := selected r
    let ceiling (x : Fin (2^L.count)) := cutBound (boundAt r x.val)
    (List.finRange (2^L.count)).all (fun x =>
      (ceiling x).bank == w && (ceiling x).cut == ((selectedStars x.val s) % 32768)) &&
      decide (5*(List.ofFn (fun x => (ceiling x).ceiling)).sum ≤ 16*(2^L.count)*(price w).mass)
  else true

theorem starBudget_eq (r : Fin 5732) : rowOK r = starBudget r := by
  unfold rowOK starBudget
  simp only [cut_selected (layout r) (canonical r) (canonical_shape r)]

theorem starBudget_window {first size : ℕ}
    (h : window (fun i => starBudget ⟨i%5732, Nat.mod_lt _ (by decide)⟩) first size = true) :
    Covers rowAt first size := by
  intro i lo hi
  exact (starBudget_eq _).trans (covers_checked h i lo hi)

end Levine.LowUnsigned
