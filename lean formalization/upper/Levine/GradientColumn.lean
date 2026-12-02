import Levine.GradientCutIndex

/-! In one systematic column the signed sum is the number of active
pivots minus twice the number whose signs disagree with the reference
row signs. This gives the two popcounts used by the native gradient
calculation and the negative-edge mask read by its distance table. -/

namespace Levine.GradientColumn

open Anchor CutSpace GradientDistance GradientMask GradientOrientation GradientScreen GradientSwitch GradientTransport QuotientBridge
open private pop_eq_sum from Levine.QuotientCoding
open private bits_xor from Levine.GradientCutIndex
open scoped BigOperators Classical

def count (m w : ℕ) : ℤ := ((List.range m).filter fun n => w.testBit n).length

def coeff {m : ℕ} (support negative : Point → ℕ) (t : Fin m) (v : Point) : ℤ :=
  if (support v).testBit t.val then (if (negative v).testBit t.val then -1 else 1) else 0

def value (m support negative active signs : ℕ) : ℤ :=
  count m (active &&& support) - 2 * count m ((signs ^^^ negative) &&& (active &&& support))

private theorem bit_value : ∀ b n c s : Bool,
    indicator (c && b) - 2 * indicator ((s != n) && (c && b)) =
      (if b then (if n then -1 else 1) else 0) * (if c then (if s then -1 else 1) else 0) := by decide

theorem value_sum (m : ℕ) (a n u s : ℕ) : value m a n u s =
    ∑ t : Fin m, (if a.testBit t.val then (if n.testBit t.val then (-1 : ℤ) else 1) else 0) *
      (if u.testBit t.val then (if s.testBit t.val then -1 else 1) else 0) := by
  unfold value count
  rw [pop_eq_sum, pop_eq_sum, Finset.mul_sum, ← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro t _
  simp only [Nat.testBit_and, Nat.testBit_xor]
  exact bit_value _ _ _ _

def positiveSigns (m s : ℕ) (t : Fin m) := !(s.testBit t.val)

theorem gradient_value {m : ℕ} (piv : Fin m → Point) (a n : Point → ℕ) (o : Point → Bit)
    (c : Point → Bool) (u s : ℕ) (hc : ∀ t, c (piv t) = u.testBit t.val) (v : Point) :
    (oriented piv (coeff a n) o).gradient c (positiveSigns m s) v = character (o v) * value m (a v) (n v) u s := by
  rw [value_sum, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro t _
  change (coeff a n t v * character (o v)) * (if c (piv t) then (if positiveSigns m s t then 1 else -1) else 0) = _
  rw [hc, mul_right_comm, mul_comm _ (character (o v))]
  cases hs : s.testBit t.val <;> simp [positiveSigns, hs, coeff]

def negativeMask (m : ℕ) (a n : Point → ℕ) (u s : ℕ) := pack fun v => exponent (value m (a v) (n v) u s)

private theorem combined (m : ℕ) (a n : Point → ℕ) (o : Point → Bit) (u s : ℕ) :
    signBits (pack o ^^^ negativeMask m a n u s) = fun v => o v + exponent (value m (a v) (n v) u s) := by
  funext v
  rw [bits_xor, negativeMask, read_pack, read_pack]

private theorem unit_character : ∀ a : Bit, |character a|=1 := by decide

theorem option_word {m : ℕ} (piv : Fin m → Point) (a n : Point → ℕ) (o : Point → Bit)
    (c u s : ℕ) (hc : ∀ t, cutBits c (piv t) = u.testBit t.val)
    (valid : correctSupport (cutBits c) ((oriented piv (coeff a n) o).gradient (cutBits c) (positiveSigns m s))) :
    signedCut (cutBits c) (signBits (pack o ^^^ negativeMask m a n u s)) =
      (oriented piv (coeff a n) o).gradient (cutBits c) (positiveSigns m s) := by
  rw [combined]
  funext v
  have eq := gradient_value piv a n o (cutBits c) u s hc v
  have hv := valid v
  cases e : cutBits c v with
  | false =>
    simp only [e, Bool.false_eq_true, if_false] at hv
    simp [signedCut, e, hv]
  | true =>
    simp only [e, if_true] at hv
    have hu : |value m (a v) (n v) u s|=1 := by
      have h : |(oriented piv (coeff a n) o).gradient (cutBits c) (positiveSigns m s) v| = 1 := by
        rcases hv with one | one <;> simp [one]
      simpa only [eq, abs_mul, unit_character, one_mul] using h
    simp only [signedCut, e, if_true, character_add, character_exponent hu, eq]

theorem uniform_option {m : ℕ} (piv : Fin m → Point) (a n : Point → ℕ) (o : Point → Bit)
    (c u s : ℕ) (hc : ∀ t, cutBits c (piv t) = u.testBit t.val)
    (valid : correctSupport (cutBits c) ((oriented piv (coeff a n) o).gradient (cutBits c) (positiveSigns m s))) :
    spread (fun _ => 1) ((oriented piv (coeff a n) o).gradient (cutBits c) (positiveSigns m s)) =
      8 * distanceRange c (pack o ^^^ negativeMask m a n u s) := by
  rw [← option_word piv a n o c u s hc valid, uniform_spread]

theorem exterior_option {m : ℕ} (piv : Fin m → Point) (a n : Point → ℕ) (o : Point → Bit)
    (c u s : ℕ) (hc : ∀ t, cutBits c (piv t) = u.testBit t.val)
    (valid : correctSupport (cutBits c) ((oriented piv (coeff a n) o).gradient (cutBits c) (positiveSigns m s))) (v : Fin 15) :
    spread (single (numbered v)) ((oriented piv (coeff a n) o).gradient (cutBits c) (positiveSigns m s)) =
      distanceRange (c &&& Quotient.simplexMask (v.val+1)) (pack o ^^^ negativeMask m a n u s) := by
  rw [← option_word piv a n o c u s hc valid, exterior_spread]

/-- The native syndrome may change negative signs outside the active
cut and add a formal character or a global reversal on the cut. Every
such representative gives the same integer distance range. -/
theorem same_syndrome (c x y : ℕ) (t : Four) (d : Bit)
    (onCut : ∀ v, cutBits c v = true → signBits x v = signBits y v + phase t d v) :
    distanceRange c x = distanceRange c y := by
  have e : signedCut (cutBits c) (signBits x) = act (phase t d) (signedCut (cutBits c) (signBits y)) := by
    funext v
    cases h : cutBits c v
    · simp [signedCut, act, h]
    · simp only [signedCut, act, h, if_true, onCut v h, character_add, mul_comm]
  have hs := affine_spread (fun _ => 1) (signedCut (cutBits c) (signBits y)) t d
  rw [← e, uniform_spread, uniform_spread] at hs
  omega

end Levine.GradientColumn
