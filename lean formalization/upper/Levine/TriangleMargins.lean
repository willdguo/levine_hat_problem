import Levine.TriangleReference

/-! The canonical triangle response leads by 1/2 against another
triangle head and by 1/4 against a physical hat outside the triangle.
The selectors on monochromatic words are arbitrary. -/

namespace Levine.Triangle

open FiniteGame Finset
open scoped BigOperators Classical

def transition (reverse : Bool) (w : Word 3) : Fin 3 :=
  if reverse then backward w else forward w

private def mixedSign (reverse : Bool) (q : Word 3) (i : Fin 3) (p : Word 3) : ℤ :=
  if ¬ mono p then signed (p i) * signed (q (transition reverse p)) else 0

private theorem mixed_ideal_margin :
    ∀ (reverse : Bool) (q : Word 3), ¬ mono q →
      4 ≤ (∑ p : Word 3, mixedSign reverse q (transition (!reverse) q) p) ∧
      ∀ i : Fin 3, i ≠ transition (!reverse) q →
        (∑ p : Word 3, mixedSign reverse q i p) ≤ 0 := by decide

private def flipAt {n : ℕ} (i : Fin n) : Word n ≃ Word n where
  toFun x j := if j = i then !(x j) else x j
  invFun x j := if j = i then !(x j) else x j
  left_inv x := by funext j; by_cases h : j = i <;> simp [h]
  right_inv x := by funext j; by_cases h : j = i <;> simp [h]

private theorem outside_head {n : ℕ} {ex : Fin 3 ↪ Fin n} {k : Fin n} (hk : k ∉ Set.range ex)
    (x : Word n) : headWord ex (flipAt k x) = headWord ex x := by
  funext i
  have h : ex i ≠ k := fun h => hk ⟨i,h⟩
  simp [headWord, flipAt, h]

private def partScore {n : ℕ} (ex : Fin 3 ↪ Fin n) (mixed : Bool)
    (g : Strategy n) (y : Word n) (k : Fin n) : ℤ :=
  ∑ x : Word n, if (if mixed then ¬ mono (headWord ex x) else mono (headWord ex x))
    then signed (x k) * signed (y (g x)) else 0

private theorem split_score {n : ℕ} (ex : Fin 3 ↪ Fin n) (g : Strategy n) (y : Word n) (k : Fin n) :
    score g y k = partScore ex true g y k + partScore ex false g y k := by
  unfold score partScore
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro x _
  by_cases h : mono (headWord ex x) <;> simp [h]

private theorem head_mixed_score {n : ℕ} (ex ey : Fin 3 ↪ Fin n) (g : Strategy n)
    (reverse : Bool) (hg : ∀ x, ¬ mono (headWord ex x) → g x = ey (transition reverse (headWord ex x)))
    (y : Word n) (i : Fin 3) : 8 * partScore ex true g y (ex i) =
      (Fintype.card (Word n) : ℤ) * ∑ p : Word 3, mixedSign reverse (headWord ey y) i p := by
  convert head_sum ex (mixedSign reverse (headWord ey y) i) using 2
  unfold partScore
  apply Finset.sum_congr rfl
  intro x _
  by_cases h : mono (headWord ex x) <;> simp [h, hg, mixedSign, headWord]

private theorem outside_mixed_score {n : ℕ} (ex ey : Fin 3 ↪ Fin n) (g : Strategy n)
    (reverse : Bool) (hg : ∀ x, ¬ mono (headWord ex x) → g x = ey (transition reverse (headWord ex x)))
    (y : Word n) (k : Fin n) (hk : k ∉ Set.range ex) : partScore ex true g y k = 0 := by
  let F (x : Word n) := if ¬ mono (headWord ex x) then signed (x k) * signed (y (g x)) else 0
  have S (x : Word n) : F (flipAt k x) = - F x := by
    by_cases h : mono (headWord ex x)
    · simp [F, outside_head hk, h]
    · have h' : ¬ mono (headWord ex (flipAt k x)) := by rwa [outside_head hk]
      simp only [F, if_pos h', if_pos h, hg _ h', hg _ h, outside_head hk]
      simp [flipAt]
  have he := (flipAt k).sum_comp F
  simp_rw [S, Finset.sum_neg_distrib] at he
  change (∑ x, F x) = 0
  omega

private theorem same_heads_mono {n : ℕ} (ex : Fin 3 ↪ Fin n) (g : Strategy n) (y : Word n) (i j : Fin 3) :
    partScore ex false g y (ex i) = partScore ex false g y (ex j) := by
  unfold partScore
  apply Finset.sum_congr rfl
  intro x _
  by_cases h : mono (headWord ex x) <;> simp [h, mono_coordinate]

theorem sum_mono_card {n : ℕ} (ex : Fin 3 ↪ Fin n) :
    4 * (∑ x, if mono (headWord ex x) then (1 : ℤ) else 0) = Fintype.card (Word n) := by
  have H := head_sum ex (fun p => if mono p then (1 : ℤ) else 0)
  have h₂ : (∑ p : Word 3, if mono p then (1 : ℤ) else 0) = 2 := by decide
  simp only [h₂] at H
  linarith

private theorem outside_mono_contrast {n : ℕ} (ex : Fin 3 ↪ Fin n) (g : Strategy n)
    (y : Word n) (i : Fin 3) (k : Fin n) (hk : k ∉ Set.range ex) :
    4 * (partScore ex false g y k - partScore ex false g y (ex i)) ≤ Fintype.card (Word n) := by
  let P (x : Word n) := if mono (headWord ex x) then |signed (x k)-signed (x (ex i))| else 0
  let C (x : Word n) := if mono (headWord ex x) then (1 : ℤ) else 0
  have hneq : ex i ≠ k := fun h => hk ⟨i,h⟩
  have hadd (x : Word n) : P (flipAt k x) + P x = 2 * C x := by
    by_cases h : mono (headWord ex x)
    · simp only [P, C, outside_head hk, h, if_true]
      change |signed (if k = k then !(x k) else x k) -
          signed (if ex i = k then !(x (ex i)) else x (ex i))| + _ = _
      simp only [if_true, if_neg hneq]
      cases x k <;> cases x (ex i) <;> decide
    · simp [P, C, outside_head hk, h]
  have hsum := Finset.sum_congr (s₁ := (Finset.univ : Finset (Word n))) rfl (fun x _ => hadd x)
  rw [Finset.sum_add_distrib, (flipAt k).sum_comp P, ← Finset.mul_sum] at hsum
  have hc : 4 * (∑ x, C x) = Fintype.card (Word n) := sum_mono_card ex
  have diff : partScore ex false g y k - partScore ex false g y (ex i) ≤ ∑ x, P x := by
    unfold partScore
    rw [← Finset.sum_sub_distrib]
    apply Finset.sum_le_sum
    intro x _
    by_cases h : mono (headWord ex x)
    · simp only [P, Bool.false_eq_true, ↓reduceIte, h]
      cases x k <;> cases x (ex i) <;> cases y (g x) <;> decide
    · simp [P, h]
  linarith

/-- The true reference score separates the winning mixed head by
at least 1/2 of the word count from each other head and 1/4 from
each external index. Reversing the cycle proves the same result
for either player. -/
theorem physical_response_margins {n : ℕ} (ex ey : Fin 3 ↪ Fin n) (g : Strategy n)
    (reverse : Bool) (hg : ∀ x, ¬ mono (headWord ex x) → g x = ey (transition reverse (headWord ex x)))
    (y : Word n) (hy : ¬ mono (headWord ey y)) :
    let w := transition (!reverse) (headWord ey y)
    (∀ i : Fin 3, i ≠ w → (Fintype.card (Word n) : ℤ) ≤
      2 * (score g y (ex w) - score g y (ex i))) ∧
    (∀ k : Fin n, k ∉ Set.range ex → (Fintype.card (Word n) : ℤ) ≤
      4 * (score g y (ex w) - score g y k)) := by
  dsimp only
  let w := transition (!reverse) (headWord ey y)
  have N : (0 : ℤ) ≤ Fintype.card (Word n) := by positivity
  obtain ⟨W, I⟩ := mixed_ideal_margin reverse (headWord ey y) hy
  have W' := mul_le_mul_of_nonneg_left W N
  rw [← head_mixed_score ex ey g reverse hg] at W'
  change _ ≤ 8 * partScore ex true g y (ex w) at W'
  constructor
  · intro i hi
    have I' := mul_le_mul_of_nonneg_left (I i hi) N
    rw [← head_mixed_score ex ey g reverse hg, mul_zero] at I'
    change _ ≤ 2 * (score g y (ex w) - score g y (ex i))
    rw [split_score ex g y (ex w), split_score ex g y (ex i), same_heads_mono ex g y w i]
    linarith
  · intro k hk
    have G := outside_mixed_score ex ey g reverse hg y k hk
    have S := outside_mono_contrast ex g y w k hk
    change _ ≤ 4 * (score g y (ex w) - score g y k)
    rw [split_score ex g y (ex w), split_score ex g y k, G]
    linarith

end Levine.Triangle
