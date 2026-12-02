import Levine.GraphicMinor

/-! Orient each physical edge from its second endpoint to its first. A
binary row of a systematic cut basis comes from a vertex coloring. Its
integer gradient is zero off the binary support and is a unit on it.
Normalize each such row to have value one at its own pivot. Every integer
vertex gradient is then a linear combination of these signed rows. -/

namespace Levine.GradientBasis

open Anchor GraphicMinor
open CutSpace (Point)
open QuotientBridge (cutMap)
open scoped BigOperators Classical

def level (b : Bit) : ℤ := if b = 1 then 1 else 0

def edge {n : ℕ} (i j : Point → Fin n) (z : Fin n → ℤ) (v : Point) : ℤ := z (i v) - z (j v)

private theorem bit_difference : ∀ a b : Bit, |level a - level b| = level (a + b) := by decide

theorem abs_edge {n : ℕ} (i j : Point → Fin n) (x : Observations n) (v : Point) :
    |edge i j (level ∘ x) v| = level (cutMap i j x v) := bit_difference _ _

/-- The entries of a signed realization record the oriented fundamental
cuts. The last assertion gives the gradient on every physical edge from
the gradients on the pivot edges. -/
structure Signed {n m : ℕ} (i j : Point → Fin n) (piv : Fin m → Point)
    (row : Fin m → Point → Bit) (A : Fin m → Point → ℤ) : Prop where
  support : ∀ t v, |A t v| = level (row t v)
  pivot : ∀ t a, A t (piv a) = if t = a then 1 else 0
  gradient : ∀ (z : Fin n → ℤ) v, edge i j z v = ∑ t, edge i j z (piv t) * A t v

theorem square_one {s : ℤ} (h : |s| = 1) : s * s = 1 := by
  calc
    s*s = s^2 := (sq s).symm
    _ = |s|^2 := (sq_abs s).symm
    _ = 1 := by rw [h, one_pow]

theorem physical {n m : ℕ} (i j : Point → Fin n) (piv : Fin m → Point)
    (b : Module.Basis (Fin m) Bit (LinearMap.range (cutMap i j)))
    (sys : ∀ t a, (b t).val (piv a) = if t = a then 1 else 0) :
    ∃ A, Signed i j piv (fun t => (b t).val) A := by
  have rows (t : Fin m) : ∃ x, cutMap i j x = (b t).val := (b t).property
  choose x hx using rows
  let raw (t : Fin m) := edge i j (level ∘ x t)
  have absRaw (t : Fin m) (v : Point) : |raw t v| = level ((b t).val v) := by
    rw [← hx t]
    exact abs_edge i j (x t) v
  let sign (t : Fin m) := raw t (piv t)
  have absSign (t : Fin m) : |sign t| = 1 := by simp [sign, absRaw, sys, level]
  let A (t : Fin m) (v : Point) := sign t * raw t v
  let f (t : Fin m) (u : Fin n) := sign t * level (x t u)
  have grad_f (t : Fin m) (v : Point) : f t (i v) - f t (j v) = A t v := by
    simp only [f, A, raw, edge, Function.comp_apply, mul_sub]
  have ap (t a : Fin m) : A t (piv a) = if t = a then 1 else 0 := by
    by_cases e : t = a
    · subst a
      exact (square_one (absSign t)).trans (if_pos rfl).symm
    · have h : |raw t (piv a)| = 0 := by simp [absRaw, sys, e, level]
      simp [A, abs_eq_zero.mp h, e]
  refine ⟨A, ⟨fun t v => ?_, ap, fun z v => ?_⟩⟩
  · simp only [A, abs_mul, absSign, one_mul, absRaw]
  · let residual (w : Fin n) := z w - ∑ t, edge i j z (piv t) * f t w
    have rd (w : Point) : residual (i w) - residual (j w) =
        edge i j z w - ∑ t, edge i j z (piv t) * A t w := by
      have h : (∑ t, edge i j z (piv t) * f t (i w)) - (∑ t, edge i j z (piv t) * f t (j w)) =
          ∑ t, edge i j z (piv t) * A t w := by
        rw [← Finset.sum_sub_distrib]
        simp only [← mul_sub, grad_f]
      dsimp only [residual, edge]
      dsimp only [edge] at h
      omega
    have same (a : Fin m) : residual (i (piv a)) = residual (j (piv a)) := by
      apply sub_eq_zero.mp
      rw [rd]
      simp [ap, mul_ite]
    have hc := colors_determined i j piv (determines_of_systematic i j piv b sys) residual same v
    exact sub_eq_zero.mp ((rd v).symm.trans (sub_eq_zero.mpr hc))

/-- Every set of active pivot cuts admits simultaneous unit signs. The
absolute value of the resulting sum at each edge is precisely its bit in
the binary sum of the selected cuts. -/
theorem signs {n m : ℕ} (i j : Point → Fin n) (piv : Fin m → Point)
    (b : Module.Basis (Fin m) Bit (LinearMap.range (cutMap i j)))
    (sys : ∀ t a, (b t).val (piv a) = if t = a then 1 else 0)
    {A : Fin m → Point → ℤ} (h : Signed i j piv (fun t => (b t).val) A) (s : Finset (Fin m)) :
    ∃ d : Fin m → ℤ, (∀ t, |d t| = if t ∈ s then 1 else 0) ∧
      ∀ v, |∑ t, d t * A t v| = level (∑ t ∈ s, (b t).val v) := by
  let z := ∑ t ∈ s, b t
  obtain ⟨x, hx⟩ := z.property
  have eval (v : Point) : cutMap i j x v = ∑ t ∈ s, (b t).val v := by
    rw [hx]
    simp only [z, Submodule.coe_sum, Finset.sum_apply]
  let d (t : Fin m) := edge i j (level ∘ x) (piv t)
  refine ⟨d, ?_, fun v => ?_⟩
  · intro t
    rw [show |d t| = level (cutMap i j x (piv t)) from abs_edge i j x _, eval]
    by_cases ht : t ∈ s <;> simp [sys, ht, level]
  · change |∑ t, edge i j (level ∘ x) (piv t) * A t v| = _
    rw [← h.gradient, abs_edge, eval]

end Levine.GradientBasis
