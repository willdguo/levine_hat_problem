import Levine.TrianglePrescription

/-! Conditioning on a monochromatic input triple leaves the usual finite
hat game. Duplicating the representative input hat lets the conditional
game run on the original number of indices. -/

namespace Levine.Triangle

open FiniteGame Finset
open scoped BigOperators Classical

def mono (w : Word 3) : Prop := w = fun _ => w 0
instance (w : Word 3) : Decidable (mono w) := inferInstanceAs (Decidable (w = fun _ => w 0))

noncomputable def collapse {n : ℕ} (e : Fin 3 ↪ Fin n) (x : Word n) : Word n :=
  writeHeads e (fun _ => x (e 0)) x

noncomputable def retractIndex {n : ℕ} (e : Fin 3 ↪ Fin n) (i : Fin n) : Fin n :=
  if i ∈ Set.range e then e 0 else i

theorem collapse_apply {n : ℕ} (e : Fin 3 ↪ Fin n) (x : Word n) (i : Fin n) :
    collapse e x i = x (retractIndex e i) := by
  by_cases h : i ∈ Set.range e <;> simp [collapse, writeHeads, retractIndex, h]

private theorem split_heads_sum {n : ℕ} (e : Fin 3 ↪ Fin n) (k : Word n → ℤ) :
    (∑ x, k x) = ∑ t : Word 3, ∑ x : {z : Word n // headWord e z = t}, k x := by
  simpa only [Fintype.sum_sigma] using
    ((Equiv.sigmaFiberEquiv (headWord e)).sum_comp k).symm

private theorem sum_constant_pattern (K : Word 3 → ℤ) :
    (∑ b : Word 3, K (fun _ => b 0)) = 4 * ∑ a : Word 3, if mono a then K a else 0 := by
  have hcount : ∀ a : Word 3,
      (∑ b : Word 3, if (fun _ : Fin 3 => b 0) = a then (1 : ℤ) else 0) =
        4 * (if mono a then 1 else 0) := by decide
  calc
    _ = ∑ b : Word 3, ∑ a : Word 3, (if (fun _ : Fin 3 => b 0) = a then (1 : ℤ) else 0) * K a := by
      simp [ite_mul]
    _ = ∑ a : Word 3, (∑ b : Word 3, if (fun _ : Fin 3 => b 0) = a then (1 : ℤ) else 0) * K a := by
      rw [Finset.sum_comm]
      simp only [Finset.sum_mul]
    _ = _ := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro a _
      rw [hcount]
      by_cases h : mono a <;> simp [h]

/-- The eight possible triple patterns are equiprobable even if the
summand depends on all the other physical hats. -/
theorem sum_collapse {n : ℕ} (e : Fin 3 ↪ Fin n) (k : Word n → ℤ) :
    (∑ x, k (collapse e x)) = 4 * ∑ x, if mono (headWord e x) then k x else 0 := by
  let F (t : Word 3) := {x : Word n // headWord e x = t}
  let K (t : Word 3) := ∑ x : F t, k x.val
  have h (t : Word 3) : (∑ x : F t, k (collapse e x)) = K (fun _ => t 0) := by
    have h1 (x : F t) : collapse e x = writeHeads e (fun _ => t 0) x := by
      unfold collapse
      rw [show x.val (e 0) = t 0 from congrFun x.property 0]
    simp_rw [h1]
    exact (fiberEquiv e t (fun _ => t 0)).sum_comp (fun z => k z.val)
  have h' (t : Word 3) : (∑ x : F t, if mono (headWord e x) then k x else 0) =
      (if mono t then K t else 0) := by
    have hp (x : F t) : headWord e x.val = t := x.property
    by_cases ht : mono t <;> simp [K, hp, ht]
  rw [split_heads_sum e (fun z => k (collapse e z)),
    split_heads_sum e (fun x => if mono (headWord e x) then k x else 0)]
  change (∑ t : Word 3, ∑ x : F t, k (collapse e x.val)) =
    4 * ∑ t : Word 3, ∑ x : F t, if mono (headWord e x.val) then k x.val else 0
  simp_rw [h, h']
  exact sum_constant_pattern K

/-- On two monochromatic triples the remaining payoff is precisely an
ordinary game, multiplied by 1/16. The two selectors may use arbitrary
input hats, including the common color of a monochromatic triple. -/
theorem both_mono_correlation {n : ℕ} (ex ey : Fin 3 ↪ Fin n) (f g : Strategy n) :
    corrNumerator (fun y => retractIndex ex (f (collapse ey y)))
      (fun x => retractIndex ey (g (collapse ex x))) =
      16 * ∑ y, ∑ x, (if mono (headWord ex x) ∧ mono (headWord ey y)
        then signed (x (f y)) * signed (y (g x)) else 0) := by
  let K (x y : Word n) := signed (x (f y)) * signed (y (g x))
  change (∑ y : Word n, ∑ x : Word n, signed (x (retractIndex ex (f (collapse ey y)))) *
    signed (y (retractIndex ey (g (collapse ex x))))) = _
  simp_rw [← collapse_apply]
  change (∑ y : Word n, ∑ x : Word n, K (collapse ex x) (collapse ey y)) = _
  have hx (y : Word n) := sum_collapse ex (fun x => K x (collapse ey y))
  simp_rw [hx]
  rw [← Finset.mul_sum]
  have hy := sum_collapse ey (fun y => ∑ x : Word n, if mono (headWord ex x) then K x y else 0)
  rw [hy, ← mul_assoc]
  norm_num
  congr 1
  funext y
  by_cases h : mono (headWord ey y) <;> simp [h, K]

theorem head_sum {n : ℕ} (e : Fin 3 ↪ Fin n) (k : Word 3 → ℤ) :
    8 * (∑ x, k (headWord e x)) = (Fintype.card (Word n) : ℤ) * ∑ t, k t := by
  rw [split_heads_sum e (fun x => k (headWord e x))]
  rw [Finset.mul_sum, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro t _
  have h : 8 * (Fintype.card {x : Word n // headWord e x = t} : ℤ) =
      Fintype.card (Word n) := by
    exact_mod_cast (show 8 * Fintype.card {x : Word n // headWord e x = t} =
      Fintype.card (Word n) by simpa only [Fintype.card_subtype] using head_fiber_count e t)
  have hp (x : {x : Word n // headWord e x = t}) : headWord e x.val = t := x.property
  simp only [hp, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, ← mul_assoc, h]

/-- The directed edge with endpoints (+,-), traversed in cyclic order. -/
def forward (w : Word 3) : Fin 3 :=
  if w 0 && !(w 1) then 0 else if w 1 && !(w 2) then 1 else 2

/-- The opposite directed transition selects the other player's winning head. -/
def backward (w : Word 3) : Fin 3 :=
  if w 0 && !(w 2) then 0 else if w 1 && !(w 0) then 1 else 2

private def mixedPay (p q : Word 3) : ℤ :=
  if ¬ mono p ∧ ¬ mono q then signed (p (backward q)) * signed (q (forward p)) else 0

private theorem mixed_total : (∑ q : Word 3, ∑ p : Word 3, mixedPay p q) = 24 := by decide

private theorem mixed_physical_total {n : ℕ} (ex ey : Fin 3 ↪ Fin n) :
    64 * (∑ y, ∑ x, mixedPay (headWord ex x) (headWord ey y)) =
      24 * (Fintype.card (Word n) : ℤ)^2 := by
  let N : ℤ := Fintype.card (Word n)
  calc
    _ = 8 * ∑ y, 8 * ∑ x, mixedPay (headWord ex x) (headWord ey y) := by
      rw [← Finset.mul_sum, ← mul_assoc]; norm_num
    _ = 8 * ∑ y, N * ∑ p, mixedPay p (headWord ey y) := by
      congr 1
      exact Finset.sum_congr rfl fun y _ => head_sum ex (fun p => mixedPay p (headWord ey y))
    _ = N * (8 * ∑ y, ∑ p, mixedPay p (headWord ey y)) := by
      rw [← Finset.mul_sum]; ring
    _ = N * (N * ∑ q, ∑ p, mixedPay p q) := by
      rw [head_sum ey (fun q => ∑ p, mixedPay p q)]
    _ = _ := by rw [mixed_total]; dsimp only [N]; ring

private theorem head_flip {n : ℕ} (e : Fin 3 ↪ Fin n) (x : Word n) :
    headWord e (flip x) = flip (headWord e x) := rfl

private theorem mono_flip (w : Word 3) : mono (flip w) ↔ mono w := by
  have h {a : Word 3} (hm : mono a) : mono (flip a) := by
    change a = fun _ => a 0 at hm
    funext i
    exact congrArg Bool.not (congrFun hm i)
  exact ⟨fun h' => by simpa only [flip_twice] using h h', h⟩

private theorem sum_mixed_sign {n : ℕ} (e : Fin 3 ↪ Fin n) (i : Fin n) :
    (∑ y : Word n, if ¬ mono (headWord e y) then signed (y i) else 0) = 0 := by
  let k (y : Word n) := if ¬ mono (headWord e y) then signed (y i) else 0
  have H (y : Word n) : k (flip y) = - k y := by
    by_cases h : mono (headWord e y) <;> simp [k, head_flip, mono_flip, h, FiniteGame.flip]
  have hh := sum_flip k
  simp_rw [H, Finset.sum_neg_distrib] at hh
  change (∑ y, k y) = 0
  omega

theorem mono_coordinate {n : ℕ} {e : Fin 3 ↪ Fin n} {x : Word n}
    (hx : mono (headWord e x)) (k : Fin 3) : x (e k) = x (e 0) := congrFun hx k

/-- A one-sided monochromatic triple contributes zero. On that side
all possible heads have the same sign. On the opposite side reversing
the entire cube cancels the unrestricted remaining coordinate. -/
private theorem one_mono_total {n : ℕ} (ex ey : Fin 3 ↪ Fin n) (f g : Strategy n)
    (inside : ∀ y, ¬ mono (headWord ey y) → f y ∈ Set.range ex) :
    (∑ y, ∑ x : Word n, if mono (headWord ex x) ∧ ¬ mono (headWord ey y)
      then signed (x (f y)) * signed (y (g x)) else 0) = 0 := by
  rw [Finset.sum_comm]
  apply Finset.sum_eq_zero
  intro x _
  by_cases hx : mono (headWord ex x)
  · have H (y : Word n) : (if mono (headWord ex x) ∧ ¬ mono (headWord ey y)
        then signed (x (f y)) * signed (y (g x)) else 0) =
      signed (x (ex 0)) * (if ¬ mono (headWord ey y) then signed (y (g x)) else 0) := by
      by_cases hy : mono (headWord ey y)
      · simp [hy]
      · obtain ⟨k, hk⟩ := inside y hy
        simp [hx, hy, ← hk, mono_coordinate hx k]
    simp_rw [H, ← Finset.mul_sum, sum_mixed_sign, mul_zero]
  · simp [hx]

/-- Against the two prescribed directed triangle responses, one-sided
monochromes cancel exactly. Both mixed words contribute 3/8 and
both monochromes contribute 1/16 times the correlation of genuine
finite strategies on independent words. -/
theorem reference_correlation {n : ℕ} (ex ey : Fin 3 ↪ Fin n) (f g : Strategy n)
    (hf : ∀ y, ¬ mono (headWord ey y) → f y = ex (backward (headWord ey y)))
    (hg : ∀ x, ¬ mono (headWord ex x) → g x = ey (forward (headWord ex x))) :
    16 * corrNumerator f g = 6 * (Fintype.card (Word n) : ℤ)^2 +
      corrNumerator (fun y => retractIndex ex (f (collapse ey y)))
        (fun x => retractIndex ey (g (collapse ex x))) := by
  let v (x y : Word n) := signed (x (f y)) * signed (y (g x))
  let a (x : Word n) := mono (headWord ex x)
  let b (y : Word n) := mono (headWord ey y)
  let m (x y : Word n) := mixedPay (headWord ex x) (headWord ey y)
  have decomposition (x y : Word n) : v x y =
      (if a x ∧ b y then v x y else 0) + (if a x ∧ ¬ b y then v x y else 0) +
      (if b y ∧ ¬ a x then v x y else 0) + m x y := by
    by_cases hx : mono (headWord ex x) <;> by_cases hy : mono (headWord ey y)
    all_goals simp [a, b, m, mixedPay, hx, hy, v, headWord, hf, hg]
  have X : (∑ y, ∑ x, if a x ∧ ¬ b y then v x y else 0) = 0 :=
    one_mono_total ex ey f g (fun y hy => ⟨_, (hf y hy).symm⟩)
  have Y : (∑ y, ∑ x, if b y ∧ ¬ a x then v x y else 0) = 0 := by
    rw [Finset.sum_comm]
    simpa only [a, b, v, mul_comm] using
      one_mono_total ey ex g f (fun x hx => ⟨_, (hg x hx).symm⟩)
  have d := congrArg (fun k : Word n → Word n → ℤ => ∑ y, ∑ x, k x y)
    (funext fun x => funext (decomposition x))
  simp only [Finset.sum_add_distrib, X, Y, add_zero] at d
  have H := both_mono_correlation ex ey f g
  have M := mixed_physical_total ex ey
  change (∑ y, ∑ x, v x y) = (∑ y, ∑ x, if a x ∧ b y then v x y else 0) +
    (∑ y, ∑ x, m x y) at d
  change _ = 16 * (∑ y, ∑ x, if a x ∧ b y then v x y else 0) at H
  change 64 * (∑ y, ∑ x, m x y) = _ at M
  change 16 * (∑ y, ∑ x, v x y) = _
  linarith

end Levine.Triangle
