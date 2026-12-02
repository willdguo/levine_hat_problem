import Levine.QuotientBridge

/-! The cut space of a high observation has positive dimension after
quotienting by the simplex code. We count the nonloop edges explicitly
so the argument also applies to ties in the physical best response. -/

namespace Levine.GraphScreen

open Anchor CutSpace QuotientBridge FiniteGame Finset
open scoped BigOperators

def edgeCount {n : ℕ} (i j : Point → Fin n) : ℤ :=
  ∑ v, if i v = j v then 0 else 1

def degree {n : ℕ} (i j : Point → Fin n) (k : Fin n) : ℤ :=
  ∑ v, if i v = j v then 0 else
    (if i v = k then 1 else 0) + (if j v = k then 1 else 0)

theorem twice_edgeCount {n : ℕ} (i j : Point → Fin n) :
    ∑ k, degree i j k = 2 * edgeCount i j := by
  unfold degree edgeCount
  rw [sum_comm, Finset.mul_sum]
  apply sum_congr rfl
  intro v _
  by_cases h : i v = j v <;> simp [h, sum_add_distrib]

theorem edgeCount_le {n : ℕ} (i j : Point → Fin n) : edgeCount i j ≤ 15 := by
  have h : ∀ v : Point, (if i v = j v then (0:ℤ) else 1) ≤ 1 := by intro v; split <;> decide
  simpa only [edgeCount, sum_const, card_univ, point_count, nsmul_eq_mul, mul_one,
    Nat.cast_ofNat] using sum_le_sum (s := (univ : Finset Point)) fun v _ ↦ h v

theorem active_count_bound {n : ℕ} (i j : Point → Fin n) :
    2 * (∑ x, size (active i j x)) ≤ edgeCount i j * (wordCount n : ℤ) := by
  unfold size active edgeCount
  rw [sum_comm, Finset.mul_sum, Finset.sum_mul]
  apply sum_le_sum
  intro v _
  by_cases h : i v = j v
  · simp [h, indicator]
  · simpa [h, wordCount] using crossings_le_half (i v) (j v)

theorem maxHits_le_size (c : Point → Bool) : maxHits c ≤ size c := by
  apply Finset.sup'_le
  intro t _
  exact sum_le_sum fun v _ ↦
    (by decide : ∀ p q : Bool, indicator (p && q) ≤ indicator p) (c v) (member t v)

theorem edgeCount_gt_twelve {n : ℕ} (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit)
    (hb : ∀ t : Point, 16 * (wordCount n : ℤ) <
      5 * ∑ v, if member t.1 v then ∑ x, value i j f x v else 0) : 12 < edgeCount i j := by
  by_contra! hsmall
  have h := total_gt_six_of_exteriors _ _ hb
  rw [sum_comm] at h
  have ha := sum_le_sum (s := (univ : Finset (Word n))) fun x _ ↦ maxHits_le_size (active i j x)
  have hc := mul_le_mul_of_nonneg_right hsmall (by positivity : 0 ≤ (wordCount n : ℤ))
  linarith [ha, hc, total_le_hits i j f, active_count_bound i j]

private theorem simplex_of_coordinates_zero (z : Point → Bit) (hz : coordinates z = 0) :
    bits z = member (axisValues z) := by
  funext v
  have he := zeroSection_coordinates z v
  have hzero : zeroSection 0 v = 0 := by unfold zeroSection; split <;> rfl
  rw [hz, hzero] at he
  have hv := (by decide : ∀ a b : Bit, 0 = a+b → a=b) _ _ he
  simp only [bits, member, hv]

theorem eight_dvd_degree_of_zero {n : ℕ} (i j : Point → Fin n)
    (hh : projected i j = 0) (k : Fin n) : (8 : ℤ) ∣ degree i j k := by
  let x : Observations n := fun a ↦ if a = k then 1 else 0
  let z := cutMap i j x
  have hz : coordinates z = 0 := DFunLike.congr_fun hh x
  have he : degree i j k = size (bits z) := by
    unfold degree size
    apply sum_congr rfl
    intro v _
    change _ = indicator (decide (((if i v = k then 1 else 0) : Bit) +
      (if j v = k then 1 else 0) ≠ 0))
    by_cases h : i v = j v <;> by_cases hi : i v = k <;> by_cases hj : j v = k <;>
      simp_all [indicator]
    all_goals decide
  rw [he, simplex_of_coordinates_zero z hz]
  exact (by decide : ∀ t : Four, (8 : ℤ) ∣ size (member t)) _

theorem projected_ne_zero {n : ℕ} (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit)
    (hb : ∀ t : Point, 16 * (wordCount n : ℤ) <
      5 * ∑ v, if member t.1 v then ∑ x, value i j f x v else 0) : projected i j ≠ 0 := by
  intro hz
  have hdiv : (8:ℤ) ∣ ∑ k, degree i j k := Finset.dvd_sum fun k _ ↦ eight_dvd_degree_of_zero i j hz k
  rw [twice_edgeCount] at hdiv
  have hlo := edgeCount_gt_twelve i j f hb
  have hhi := edgeCount_le i j
  omega

theorem physical_projected_ne_zero {n : ℕ} (hn : 0 < n) (g : Strategy n)
    {T : Three →ₗ[Bit] Observations n} (hT : Maximizes (halfRange hn g) T)
    (y : Observations n) (hh : (16 / 5 : ℝ) < exterior (halfRange hn g) T y) :
    let S := extend T y
    projected (head hn g S) (tail hn g S) ≠ 0 :=
  projected_ne_zero _ _ _ (physical_exterior_budget hn g hT y hh)

end Levine.GraphScreen
