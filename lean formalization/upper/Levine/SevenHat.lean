import Levine.Certificates
import Mathlib.Data.Finset.Lattice.Fold
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.NormNum

/-!
# The seven-hat chart

The rows below are the edges and normal weights of the exceptional graph
in the sharp catalogue. The two sums over 128 words and 16 labels are
reduced by Lean's kernel. The subsequent inequalities quantify over every
conditional distribution of the selected label.
-/

namespace Levine.SevenHat

open Levine.Certificate
open scoped BigOperators

abbrev Word := Fin 128
abbrev Label := Fin 16
abbrev Slot := Fin 15

/-- Four-bit dot product over the two-element field, encoded as a Boolean. -/
def oddDot (a b : ℕ) : Bool :=
  let m := a &&& b
  (m.testBit 0 != m.testBit 1) != (m.testBit 2 != m.testBit 3)

def edge : Slot → Fin 7 × Fin 7 :=
  ![(1,2), (0,3), (0,4), (1,3), (1,4), (0,1), (0,2), (1,2),
    (3,5), (0,6), (0,5), (1,6), (1,5), (0,2), (0,1)]

def normal : Slot → ℤ := ![1,0,0,0,2,0,1,1,0,0,0,2,0,1,0]
def coefficient : Slot → ℤ := ![4,2,4,6,4,4,4,4,8,4,6,4,2,4,4]
def inside (t v : Slot) : Bool := oddDot (t.val + 1) (v.val + 1)

def bit (x : Word) (i : Fin 7) : ℤ := if x.val.testBit i.val then 1 else 0

/-- The difference of the two zero-one bits equals half the difference
of their signs. -/
def cost (x : Word) (r : Label) (v : Slot) : ℤ :=
  let e := edge v
  (bit x e.1 - bit x e.2) * (if oddDot r.val (v.val + 1) then -1 else 1)

def exterior (t : Slot) (x : Word) (r : Label) : ℤ :=
  ∑ v, if inside t v then cost x r v else 0

def score (x : Word) (r : Label) : ℤ := ∑ v, coefficient v * cost x r v

/- A seven-hat chart matched to a repeated triangle at normal 6 shares
the six old positions numbered 1, 6, 7, 8, 14, 15 in the manuscript. -/
def shared : List Slot := [0, 5, 6, 7, 13, 14]
def bad (x : Word) (r : Label) : ℤ :=
  if shared.any (fun v ↦ decide (cost x r v < 0)) then 1 else 0

def cap (charge : ℤ) (x : Word) : ℤ :=
  Finset.univ.sup' Finset.univ_nonempty (fun r ↦ score x r - charge * bad x r)

theorem coefficient_eq :
    ∀ v, (∑ t, if inside t v then normal t else 0) = coefficient v := by decide

theorem normal_nonneg : ∀ t, 0 ≤ normal t := by decide
theorem normal_sum : ∑ t, normal t = 8 := by decide

theorem score_eq (x : Word) (r : Label) :
    (∑ t, normal t * exterior t x r) = score x r := by
  unfold exterior score
  rw [sum_exterior_weights, ← funext coefficient_eq]

theorem score_le (charge : ℤ) (x : Word) (r : Label) :
    score x r ≤ cap charge x + charge * bad x r := by
  have h : score x r - charge * bad x r ≤ cap charge x :=
    Finset.le_sup' (fun s ↦ score x s - charge * bad x s) (Finset.mem_univ r)
  omega

set_option maxRecDepth 32768 in
set_option maxHeartbeats 8000000 in
theorem raw_support_sum : ∑ x, cap 0 x = 3280 := by decide

set_option maxRecDepth 32768 in
set_option maxHeartbeats 8000000 in
theorem shared_support_sum : ∑ x, cap 12 x = 3208 := by decide

abbrev Law := Decoder Word Label ℚ

def uniform (_ : Word) : ℚ := 1 / 128
def errorMass (p : Law) : ℚ :=
  expectation uniform p (fun x r ↦ (bad x r : ℚ))

def BoundsAllExteriors (p : Law) (B : ℚ) : Prop :=
  ∀ t, B ≤ expectation uniform p (fun x r ↦ (exterior t x r : ℚ))

theorem priced_bound (p : Law) {B : ℚ} (hB : BoundsAllExteriors p B) (charge : ℤ) :
    8 * B ≤ (↑(∑ x, cap charge x) : ℚ) / 128 + (charge : ℚ) * errorMass p := by
  have h := weighted_exterior_le uniform (by intro x; norm_num [uniform]) p
    (fun t ↦ (normal t : ℚ)) (by intro t; dsimp only; exact_mod_cast normal_nonneg t)
    (fun t x r ↦ (exterior t x r : ℚ)) B hB (fun x ↦ (cap charge x : ℚ))
    (fun x r ↦ (charge : ℚ) * (bad x r : ℚ)) (by
      intro x r
      dsimp only
      exact_mod_cast (score_eq x r).le.trans (score_le charge x r))
  have hn : (∑ t, (normal t : ℚ)) = 8 := by exact_mod_cast normal_sum
  rw [hn, expectation_scale] at h
  simpa only [uniform, ← Finset.mul_sum, Int.cast_sum, div_eq_inv_mul, mul_one,
    errorMass] using h

/-- The sharp raw price of the exceptional seven-hat graph gives this
upper bound for every conditional choice of the four-bit label. -/
theorem raw_upper (p : Law) {B : ℚ} (hB : BoundsAllExteriors p B) : B ≤ 205 / 64 := by
  have h := priced_bound p hB 0
  rw [raw_support_sum] at h
  norm_num at h ⊢
  linarith

/-- When the six shared positions have total mismatch probability at most
3/80, the seven-hat exterior is below the strict cutoff 16/5. -/
theorem triangle_incompatible (p : Law) {B : ℚ}
    (hB : BoundsAllExteriors p B) (herr : errorMass p ≤ 3 / 80) :
    B ≤ 2041 / 640 ∧ B < 16 / 5 := by
  have h := priced_bound p hB 12
  rw [shared_support_sum] at h
  norm_num at h
  constructor <;> linarith

end Levine.SevenHat
