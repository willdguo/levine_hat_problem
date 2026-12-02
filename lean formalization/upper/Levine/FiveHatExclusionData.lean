import Levine.FiveHatReferences
import Levine.SevenHat
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases

/-! Direct support bounds for the five-hat normals excluded by the
local cycle certificates. It suffices to use the fifteen exterior inequalities and the minimality
of the designated anchor. The numerical supports use the actual 32
words and all sixteen possible decoding labels.
A decoder may have any conditional distribution on all sixteen labels.
-/

namespace Levine.FiveHats.Exclusions

open scoped BigOperators
open Finset Levine.Certificate

abbrev Slot := Fin 15
abbrev Label := Fin 16
abbrev Law := Decoder FlipPattern Label ℚ

def edge (shape : Fin 3) : Slot → Head × Head :=
  match shape.val with
  | 0 => ![(0,2),(1,3),(0,1),(1,4),(2,4),(3,4),(2,3),(1,3),
           (0,4),(2,4),(0,4),(3,2),(0,3),(1,2),(0,1)]
  | 1 => ![(0,2),(3,1),(0,1),(3,4),(3,4),(1,4),(1,2),(2,4),
           (0,3),(2,4),(0,4),(2,1),(0,1),(2,3),(0,3)]
  | _ => ![(0,1),(3,2),(3,2),(4,2),(0,2),(4,3),(0,1),(1,4),
           (0,4),(1,4),(0,4),(1,2),(0,2),(1,3),(0,3)]

def bit (x : FlipPattern) (i : Head) : ℤ := if x.val.testBit i.val then 1 else 0
def phase (r : Label) (v : Slot) : ℤ :=
  if SevenHat.oddDot r.val (v.val + 1) then -1 else 1

def exterior (shape : Fin 3) (t : Slot) (x : FlipPattern) (r : Label) : ℤ :=
  ∑ v, if SevenHat.oddDot (t.val + 1) (v.val + 1) then
    let e := edge shape v
    (bit x e.1 - bit x e.2) * phase r v
  else 0

/-- The first five witnesses refer to the first cyclic template, the
next five to the second, and the last six to the 103/32 template. -/
def shape (k : Fin 16) : Fin 3 := if k.val < 5 then 0 else if k.val < 10 then 1 else 2
/-- Normal numbers in the tables are zero-based. -/
def anchor (k : Fin 16) : Slot := (#[2, 3, 4, 12, 14, 3, 5, 6, 7, 12, 3, 4, 6, 7, 8, 13] : Array Slot)[k.val]!

private def weightsTable (k : Fin 16) : Array ℤ :=
  match k.val with
  | 0 => #[0, 3, -3, 0, 0, 2, 0, 3, 0, 0, 2, 0, 0, 0, 0]
  | 1 => #[0, 2, 0, -3, 0, 3, 2, 3, 0, 0, 0, 0, 0, 0, 0]
  | 2 => #[0, 3, 0, 0, -3, 0, 2, 2, 0, 0, 3, 0, 0, 0, 0]
  | 3 => #[0, 2, 0, 0, 0, 2, 3, 0, 0, 0, 3, 0, -3, 0, 0]
  | 4 => #[0, 0, 0, 0, 0, 3, 3, 2, 0, 0, 2, 0, 0, 0, -3]
  | 5 => #[0, 0, 0, -2, 2, 0, 0, 0, 0, 1, 1, 0, 0, 1, 1]
  | 6 => #[0, 0, 1, 0, 1, -2, 0, 0, 0, 1, 0, 1, 0, 0, 2]
  | 7 => #[0, 1, 0, 0, 1, 0, -2, 0, 1, 0, 2, 0, 0, 1, 0]
  | 8 => #[1, 2, 1, 0, 0, 0, 0, -2, 1, 0, 1, 0, 0, 0, 0]
  | 9 => #[1, 1, 2, 0, 0, 0, 0, 0, 0, 0, 0, 1, -2, 0, 1]
  | 10 => #[0, 0, 0, -1, 0, 0, 0, 0, 0, 1, 2, 0, 1, 0, 1]
  | 11 => #[0, 0, 2, 0, -2, 0, 0, 0, 0, 2, 2, 0, 1, 0, 1]
  | 12 => #[0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 2, 0, 3, 0, 2]
  | 13 => #[0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 2, 0, 2, 0, 1]
  | 14 => #[0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 3, 1, 2, 0, 1]
  | _ => #[0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 2, -1, 1]

private def slotsTable (k : Fin 16) : Array ℤ :=
  match k.val with
  | 0 => #[-1, 4, 5, 2, 1, 2, 3, 5, 0, 5, 10, 7, 2, 3, 8]
  | 1 => #[2, 7, 5, 2, 0, -1, 1, 3, 5, 10, 8, 5, 3, 2, 4]
  | 2 => #[2, 8, 0, -1, 3, 3, 5, 5, 1, 7, 5, 4, 2, 2, 10]
  | 3 => #[3, 10, 1, 2, 5, 2, 5, 0, 3, 4, 7, 8, -1, 2, 5]
  | 4 => #[2, 5, 3, 3, 5, 2, 0, 1, 5, 8, 4, 10, 2, -1, 7]
  | 5 => #[4, 4, 4, 2, 0, 2, 0, 4, 4, 0, 4, 2, 0, 2, 0]
  | 6 => #[4, 2, 0, 2, 0, 4, 4, 4, 4, 0, 2, 0, 2, 4, 0]
  | 7 => #[2, 2, 4, 0, 4, 4, 0, 4, 0, 0, 4, 2, 0, 4, 2]
  | 8 => #[4, 4, 4, 0, 4, 4, 4, 0, 0, 2, 2, 0, 0, 2, 2]
  | 9 => #[2, 4, 0, 0, 4, 2, 4, 0, 4, 2, 4, 0, 2, 4, 0]
  | 10 => #[4, 4, 2, 1, 1, 3, 1, 5, 1, 1, 3, 2, 2, 0, 2]
  | 11 => #[4, 7, 1, 0, 4, 5, 3, 6, 2, 3, 1, 2, 6, 1, 3]
  | 12 => #[6, 3, 3, 4, 2, 5, 1, 7, -1, 2, 4, 1, 5, 2, 4]
  | 13 => #[5, 3, 2, 3, 2, 4, 1, 4, -1, 1, 2, 1, 2, 0, 3]
  | 14 => #[5, 4, 1, 4, 3, 6, 1, 6, 1, 2, 5, 2, 3, 0, 5]
  | _ => #[4, 2, 2, 2, 0, 4, 2, 4, 0, 2, 2, 2, 4, 0, 2]

private def capsTable (k : Fin 16) : Array ℤ :=
  match k.val with
  | 0 => #[0, 24, 27, 25, 18, 24, 19, 25, 23, 25, 32, 20, 21, 23, 22, 20, 20, 24, 29, 11, 26, 22, 27, 23, 27, 31, 34, 18, 25, 27, 24, 0]
  | 1 => #[0, 27, 23, 32, 20, 29, 27, 34, 18, 19, 21, 22, 26, 27, 25, 24, 24, 25, 25, 20, 24, 11, 31, 18, 24, 25, 23, 20, 22, 23, 27, 0]
  | 2 => #[0, 20, 24, 24, 23, 27, 25, 31, 27, 29, 25, 11, 32, 34, 20, 18, 18, 26, 24, 22, 21, 25, 23, 27, 19, 27, 25, 23, 22, 24, 20, 0]
  | 3 => #[0, 18, 20, 26, 27, 19, 29, 27, 24, 24, 24, 22, 25, 25, 11, 23, 23, 21, 27, 25, 32, 22, 34, 24, 25, 23, 31, 27, 20, 20, 18, 0]
  | 4 => #[0, 23, 18, 21, 24, 25, 24, 23, 20, 27, 26, 25, 24, 31, 22, 27, 27, 32, 19, 22, 25, 20, 25, 20, 29, 34, 27, 24, 11, 18, 23, 0]
  | 5 => #[0, 16, 12, 12, 12, 20, 12, 12, 12, 16, 8, 8, 20, 20, 20, 12, 12, 12, 12, 12, 8, 8, 12, 12, 16, 16, 12, 12, 16, 12, 16, 0]
  | 6 => #[0, 12, 12, 16, 16, 12, 16, 16, 12, 8, 20, 16, 20, 8, 20, 12, 12, 12, 8, 12, 12, 12, 8, 12, 12, 12, 20, 16, 12, 12, 12, 0]
  | 7 => #[0, 12, 12, 8, 12, 20, 16, 16, 12, 12, 12, 12, 8, 20, 12, 16, 16, 20, 12, 8, 16, 20, 16, 12, 12, 12, 12, 12, 8, 12, 12, 0]
  | 8 => #[0, 12, 16, 16, 12, 8, 12, 8, 12, 16, 12, 16, 12, 12, 12, 12, 12, 20, 20, 20, 12, 20, 12, 12, 8, 16, 8, 12, 12, 16, 12, 0]
  | 9 => #[0, 12, 12, 12, 12, 12, 8, 12, 16, 12, 20, 12, 12, 12, 8, 12, 12, 8, 20, 20, 16, 12, 16, 16, 16, 8, 20, 12, 16, 12, 12, 0]
  | 10 => #[0, 14, 13, 17, 12, 14, 11, 11, 11, 15, 14, 18, 11, 13, 12, 14, 14, 12, 15, 11, 12, 14, 13, 11, 19, 17, 16, 12, 15, 13, 14, 0]
  | 11 => #[0, 23, 19, 28, 20, 21, 21, 16, 17, 22, 22, 27, 21, 12, 26, 17, 17, 16, 18, 21, 21, 22, 20, 17, 24, 23, 21, 20, 20, 19, 23, 0]
  | 12 => #[0, 21, 19, 26, 18, 17, 21, 16, 17, 16, 18, 21, 23, 20, 24, 21, 21, 18, 22, 23, 19, 18, 24, 17, 28, 25, 19, 18, 22, 19, 21, 0]
  | 13 => #[0, 14, 12, 14, 13, 15, 11, 11, 12, 12, 12, 12, 15, 13, 15, 13, 13, 15, 15, 15, 14, 16, 14, 12, 17, 19, 15, 13, 10, 12, 14, 0]
  | 14 => #[0, 23, 16, 27, 17, 18, 13, 14, 16, 17, 18, 21, 23, 22, 25, 24, 24, 19, 24, 23, 19, 20, 21, 16, 28, 23, 26, 17, 21, 16, 23, 0]
  | _ => #[0, 14, 14, 16, 12, 14, 14, 8, 10, 12, 12, 14, 14, 12, 16, 14, 14, 12, 16, 14, 14, 16, 16, 10, 16, 14, 14, 12, 16, 14, 14, 0]


def normal (k : Fin 16) (s : Slot) : ℤ := (weightsTable k)[s.val]!
private def coefficient (k : Fin 16) (v : Slot) : ℤ := (slotsTable k)[v.val]!
def cap (k : Fin 16) (x : FlipPattern) : ℤ := (capsTable k)[x.val]!

private def cost (k : Fin 16) (x : FlipPattern) (r : Label) (v : Slot) : ℤ :=
  let e := edge (shape k) v
  (bit x e.1 - bit x e.2) * phase r v

def rowScore (k : Fin 16) (x : FlipPattern) (r : Label) : ℤ :=
  ∑ v, coefficient k v * cost k x r v

set_option maxHeartbeats 0 in
private theorem coefficients : ∀ (k : Fin 16) (v : Slot), (∑ t : Slot, if SevenHat.oddDot (t.val+1) (v.val+1)
    then normal k t else 0) = coefficient k v := by
  intro k
  fin_cases k <;> decide +kernel

private theorem aggregate (k : Fin 16) (x : FlipPattern) (r : Label) :
    (∑ t, normal k t * exterior (shape k) t x r) = rowScore k x r := by
  unfold exterior rowScore cost
  rw [sum_exterior_weights]
  simp only [coefficients]

private theorem nonnegative_away : ∀ k t, t ≠ anchor k → 0 ≤ normal k t := by decide +kernel
private theorem nonnegative_sum : ∀ k, 0 ≤ ∑ t, normal k t := by decide +kernel

private theorem totals : ∀ k, 5 * (∑ x, cap k x) < 512 * (∑ t, normal k t) := by decide +kernel

def uniform (_ : FlipPattern) : ℚ := 1/32

/-- Every exterior is at least 16/5 and the nominated normal attains
the least exterior value. The decoder may randomize arbitrarily after
observing its five graph hats. -/
def Possible (shape : Fin 3) (a : Slot) (p : Law) : Prop :=
  let E (s : Slot) := expectation uniform p (fun x r => (exterior shape s x r : ℚ))
  (∀ s, 16 / 5 ≤ E s) ∧ (∀ s, E a ≤ E s)

/-- A pointwise cap on the weighted graph score contradicts the fifteen
exterior inequalities for this designated least normal. -/
theorem excludes_of_support (k : Fin 16) (hcap : ∀ x r, rowScore k x r ≤ cap k x)
    (p : Law) : ¬ Possible (shape k) (anchor k) p := by
  intro h
  let E (t : Slot) : ℚ := expectation uniform p (fun x r => (exterior (shape k) t x r : ℚ))
  have hE : (∀ t, 16 / 5 ≤ E t) ∧ (∀ t, E (anchor k) ≤ E t) := h
  have hnonneg : (0 : ℚ) ≤ ∑ t, (normal k t : ℚ) := by exact_mod_cast nonnegative_sum k
  have hd : 0 ≤ ∑ t, (normal k t : ℚ) * (E t - E (anchor k)) := by
    apply Finset.sum_nonneg
    intro t _
    by_cases ht : t = anchor k
    · simp [ht]
    · exact mul_nonneg (by exact_mod_cast nonnegative_away k t ht) (sub_nonneg.mpr (hE.2 t))
  simp only [mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul] at hd
  have hl : (∑ t, (normal k t : ℚ)) * (16/5) ≤ ∑ t, (normal k t : ℚ) * E t :=
    (mul_le_mul_of_nonneg_left (hE.1 (anchor k)) hnonneg).trans (sub_nonneg.mp hd)
  have hs : expectation uniform p (fun x r => (rowScore k x r : ℚ)) =
      ∑ t, (normal k t : ℚ) * E t := by
    simp_rw [← aggregate, Int.cast_sum, Int.cast_mul]
    rw [expectation_sum]
    exact sum_congr rfl fun t _ => expectation_scale _ _ _ _
  have hu := expectation_mono uniform (fun x => by norm_num [uniform]) p
    (f := fun x r => (rowScore k x r : ℚ)) (g := fun x _ => (cap k x : ℚ))
    (by
      intro x r
      change (rowScore k x r : ℚ) ≤ (cap k x : ℚ)
      exact_mod_cast hcap x r)
  rw [hs, expectation_left] at hu
  simp only [uniform, ← Finset.mul_sum] at hu
  have ht : (5 : ℚ) * (∑ x, (cap k x : ℚ)) < 512 * (∑ t, (normal k t : ℚ)) := by
    exact_mod_cast totals k
  linarith

end Levine.FiveHats.Exclusions
