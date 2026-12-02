import Levine.GradientBasis

/-! On an induced support cycle, sum the selected binary basis rows. On
each cycle column exactly two of them are nonzero, so this binary cut
vanishes. Its signed gradient therefore vanishes there, whereas it is a
unit on each selected pivot. The two terms around every column cancel.
Multiplying these identities determines the product of the edge signs. -/

namespace Levine.GradientBasis

open Anchor GraphicMinor
open CutSpace (Point)
open QuotientBridge (cutMap)
open scoped BigOperators Classical

private theorem sum_two {ι R : Type*} [DecidableEq ι] [AddCommMonoid R]
    (s : Finset ι) (a b : ι) (ha : a ∈ s) (hb : b ∈ s) (hne : a ≠ b) (f : ι → R)
    (other : ∀ t ∈ s, t ≠ a → t ≠ b → f t = 0) : ∑ t ∈ s, f t = f a + f b := by
  have sub : ({a, b} : Finset ι) ⊆ s := by
    intro t ht
    rcases Finset.mem_insert.mp ht with eq | singleton
    · simpa only [eq] using ha
    · simpa only [Finset.mem_singleton.mp singleton] using hb
  have h := Finset.sum_subset (f := f) sub (by
    intro t ht outside
    simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at outside
    exact other t ht outside.1 outside.2)
  rw [← h]
  simp [hne]

private theorem cancellation {a b l r : ℤ} (ha : a * a = 1) (hr : r * r = 1)
    (vanish : a*l + b*r = 0) : l*r = -(a*b) := by
  have he : a*l = -(b*r) := by omega
  calc
    l*r = (a*a)*(l*r) := by rw [ha, one_mul]
    _ = a*(a*l)*r := by ring
    _ = -(a*b)*(r*r) := by rw [he]; ring
    _ = -(a*b) := by rw [hr, mul_one]

private theorem product_pair {k : ℕ} (next : Fin k ≃ Fin k) (d : Fin k → ℤ)
    (h : ∀ t, d t * d t = 1) : (∏ t, d t * d (next t)) = 1 := by
  rw [Finset.prod_mul_distrib, Equiv.prod_comp next d, ← Finset.prod_mul_distrib]
  simp [h]

/-- Every chordless cycle on `k` selected rows and `k` columns has sign
product `(-1)^k`. The statement also allows a disjoint union of cycles. -/
theorem chordless {n m k : ℕ} (i j : Point → Fin n) (piv : Fin m → Point)
    (b : Module.Basis (Fin m) Bit (LinearMap.range (cutMap i j)))
    (sys : ∀ t a, (b t).val (piv a) = if t = a then 1 else 0)
    {A : Fin m → Point → ℤ} (hA : Signed i j piv (fun t => (b t).val) A)
    (row : Fin k ↪ Fin m) (col : Fin k → Point) (next : Fin k ≃ Fin k)
    (distinct : ∀ t, t ≠ next t)
    (cells : ∀ t u, (b (row t)).val (col u) = if t = u ∨ t = next u then 1 else 0) :
    (∏ t, A (row t) (col t) * A (row (next t)) (col t)) = (-1)^k := by
  let s := Finset.univ.map row
  have selected (t : Fin k) : row t ∈ s := Finset.mem_map.mpr ⟨t, Finset.mem_univ _, rfl⟩
  have sep (t : Fin k) : row t ≠ row (next t) := fun e => distinct t (row.injective e)
  obtain ⟨d, hd, eval⟩ := signs i j piv b sys hA s
  have sq (t : Fin k) : d (row t) * d (row t) = 1 := square_one (by simp [hd, selected])
  have pair (t : Fin k) : A (row t) (col t) * A (row (next t)) (col t) = -(d (row t) * d (row (next t))) := by
    apply cancellation (sq t) (square_one (by simp [hA.support, cells, level]))
    have bits : (∑ u ∈ s, (b u).val (col t)) = 0 := by
      rw [sum_two s (row t) (row (next t)) (selected t) (selected _) (sep t)]
      · simpa only [cells, true_or, or_true, if_true] using (by decide : (1 : Bit) + 1 = 0)
      · intro u hu h₁ h₂
        obtain ⟨a, _, rfl⟩ := Finset.mem_map.mp hu
        exact (cells a t).trans (if_neg (by
          rintro (e | e)
          · exact h₁ (congrArg row e)
          · exact h₂ (congrArg row e)))
    have vanish := eval (col t)
    rw [bits] at vanish
    have zeros : |∑ u, d u * A u (col t)| = 0 := by simpa [level] using vanish
    have actual := abs_eq_zero.mp zeros
    rw [sum_two Finset.univ (row t) (row (next t)) (Finset.mem_univ _) (Finset.mem_univ _) (sep t)] at actual
    · exact actual
    · intro u _ h₁ h₂
      by_cases hu : u ∈ s
      · obtain ⟨a, _, rfl⟩ := Finset.mem_map.mp hu
        have others : ¬(a = t ∨ a = next t) := by
          rintro (e | e)
          · exact h₁ (congrArg row e)
          · exact h₂ (congrArg row e)
        have hz : |A (row a) (col t)| = 0 := by simp [hA.support, cells, others, level]
        rw [abs_eq_zero.mp hz, mul_zero]
      · have hz : |d u| = 0 := by rw [hd, if_neg hu]
        rw [abs_eq_zero.mp hz, zero_mul]
  calc
    (∏ t, A (row t) (col t) * A (row (next t)) (col t)) =
        ∏ t, (-1 : ℤ) * (d (row t) * d (row (next t))) := by simp only [pair, neg_one_mul]
    _ = (-1)^k := by
      rw [Finset.prod_mul_distrib, product_pair next (fun t => d (row t)) sq]
      simp

end Levine.GradientBasis
