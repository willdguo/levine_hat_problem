import Levine.CutSpace

/-! The incidence catalogue uses graphs without loops. We can choose two
different witnesses even when the whole score vector is constant. Both
choices depend only on the observation, so they agree on every old slot
of two extensions of the same anchor. -/

namespace Levine.Ordered

open Finset FiniteGame Anchor CutSpace
open scoped BigOperators Classical

private def other {n : ℕ} (hn : 2 ≤ n) (j : Fin n) : Fin n :=
  if j.val = 0 then ⟨1, by omega⟩ else ⟨0, by omega⟩

private theorem other_ne {n : ℕ} (hn : 2 ≤ n) (j : Fin n) : other hn j ≠ j := by
  unfold other
  split <;> intro he <;> have := congrArg Fin.val he <;> simp_all

noncomputable def firstHat {n : ℕ} (hn : 2 ≤ n) (g : Strategy n) (y : Observations n) : Fin n :=
  bestResponse (by omega) g (physicalWord n y)

noncomputable def secondHat {n : ℕ} (hn : 2 ≤ n) (g : Strategy n) (y : Observations n) : Fin n :=
  let j := bestResponse (by omega) g (flip (physicalWord n y))
  if j = firstHat hn g y then other hn j else j

theorem distinct {n : ℕ} (hn : 2 ≤ n) (g : Strategy n) (y : Observations n) :
    firstHat hn g y ≠ secondHat hn g y := by
  unfold secondHat
  dsimp only
  split
  · rename_i h
    rw [← h]
    exact (other_ne _ _).symm
  · exact Ne.symm ‹_›

theorem second_score {n : ℕ} (hn : 2 ≤ n) (g : Strategy n) (y : Observations n) :
    score g (physicalWord n y) (secondHat hn g y) = minScore (by omega) g (physicalWord n y) := by
  unfold secondHat
  dsimp only
  split
  · rename_i h
    have hm : minScore (by omega) g (physicalWord n y) = maxScore (by omega) g (physicalWord n y) :=
      congrArg (score g (physicalWord n y)) h
    exact le_antisymm ((score_le_maxScore _ _ _ _).trans (le_of_eq hm.symm))
      (minScore_le_score _ _ _ _)
  · rfl

theorem old_pairs_fixed {n : ℕ} (hn : 2 ≤ n) (g : Strategy n)
    (T : Three →ₗ[Bit] Observations n) (y z : Observations n) (u : Three) :
    (firstHat hn g (extend T y (u,0)), secondHat hn g (extend T y (u,0))) =
    (firstHat hn g (extend T z (u,0)), secondHat hn g (extend T z (u,0))) := by
  simp [extend]

theorem score_gap {n : ℕ} (hn : 2 ≤ n) (g : Strategy n)
    (S : Four →ₗ[Bit] Observations n) (v : Point) :
    let i := fun w : Point => firstHat hn g (S w.1)
    let j := fun w : Point => secondHat hn g (S w.1)
    2 * (∑ x, value i j (fun x => selectedLabel S (g x)) x v) =
      maxScore (by omega) g (physicalWord n (S v.1)) - minScore (by omega) g (physicalWord n (S v.1)) := by
  dsimp only
  have hbit : ∀ a b : Bool, 2 * (indicator a - indicator b) = signed a - signed b := by decide
  rw [← second_score hn g]
  change _ = score g (physicalWord n (S v.1)) (firstHat hn g (S v.1)) - _
  simp only [score, ← sum_sub_distrib, Finset.mul_sum]
  apply sum_congr rfl
  intro x _
  rw [value, ← mul_assoc, hbit, sub_mul]
  rfl

theorem range_eq {n : ℕ} (hn : 2 ≤ n) (g : Strategy n)
    (S : Four →ₗ[Bit] Observations n) (v : Point) :
    halfRange (by omega) g (S v.1) =
      (↑(∑ x, value (fun w : Point => firstHat hn g (S w.1))
        (fun w : Point => secondHat hn g (S w.1))
        (fun x => selectedLabel S (g x)) x v) : ℝ) / (wordCount n : ℝ) := by
  have h := score_gap hn g S v
  dsimp only at h
  unfold halfRange
  rw [← h, Int.cast_mul]
  push_cast
  field_simp [ne_of_gt (wordCount_pos n)]

/-- The one-hat game has identically zero correlation. A high strategy
therefore has at least two available hats. -/
theorem two_of_high {n : ℕ} (hn : 0 < n) (g : Strategy n) (h : 2/5 < bestValue hn g) :
    2 ≤ n := by
  by_contra! hl
  have hn1 : n = 1 := by omega
  subst n
  have hz (y : Observations 1) : halfRange hn g y = 0 := by
    unfold halfRange maxScore minScore
    rw [Subsingleton.elim (bestResponse hn g (flip (physicalWord 1 y))) (bestResponse hn g (physicalWord 1 y))]
    simp
  have hs := sum_halfRange hn g
  simp [hz] at hs
  have hp := wordCount_pos 1
  nlinarith

end Levine.Ordered
