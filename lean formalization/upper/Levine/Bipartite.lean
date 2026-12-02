import Levine.CutSpace

/-! The active cut of a bipartite graph has the same distribution as its
complement. No two formal exteriors cover more than twelve slots. -/

namespace Levine.CutSpace

open Finset FiniteGame Anchor
open scoped BigOperators

theorem union_bound : ∀ s t : Four,
    ∑ v : Point, indicator (member s v || member t v) ≤ 12 := by decide

theorem complementary_hits (c : Point → Bool) :
    maxHits c + maxHits (fun v => !(c v)) ≤ 12 := by
  obtain ⟨s, _, hs⟩ := Finset.exists_mem_eq_sup' univ_nonempty (hits c)
  obtain ⟨t, _, ht⟩ := Finset.exists_mem_eq_sup' univ_nonempty (hits (fun v => !(c v)))
  have hbit : ∀ p a b : Bool,
      indicator (p && a) + indicator ((!p) && b) ≤ indicator (a || b) := by decide
  change univ.sup' univ_nonempty (hits c) + univ.sup' univ_nonempty (hits _) ≤ 12
  rw [hs, ht, hits, hits, ← sum_add_distrib]
  exact (sum_le_sum fun v _ => hbit (c v) (member s v) (member t v)).trans (union_bound s t)

private def flipSide {n : ℕ} (s : Fin n → Bool) : Word n ≃ Word n where
  toFun x j := x j != s j
  invFun x j := x j != s j
  left_inv x := by funext j; exact (by decide : ∀ a b : Bool, ((a != b) != b) = a) _ _
  right_inv x := by funext j; exact (by decide : ∀ a b : Bool, ((a != b) != b) = a) _ _

theorem bipartite_sum {n : ℕ} (i j : Point → Fin n) (s : Fin n → Bool)
    (hs : ∀ v, s (i v) ≠ s (j v)) :
    ∑ x, maxHits (active i j x) ≤ 6 * (wordCount n : ℤ) := by
  have hbits : ∀ a b p q : Bool, p ≠ q → ((a != p) != (b != q)) = !(a != b) := by decide
  have he (x : Word n) : active i j (flipSide s x) = fun v => !(active i j x v) := by
    funext v
    exact hbits _ _ _ _ (hs v)
  have h := Finset.sum_le_sum (s := (univ : Finset (Word n)))
    (fun x _ => complementary_hits (active i j x))
  simp_rw [← he] at h
  rw [sum_add_distrib, Equiv.sum_comp (flipSide s) (fun x => maxHits (active i j x))] at h
  simp only [sum_const, card_univ, nsmul_eq_mul] at h
  change _ ≤ 6 * (Fintype.card (Word n) : ℤ)
  linarith

/-- Any graph with a common decoder for which all fifteen exteriors
exceed the threshold has no bipartition, for any number of input hats. -/
theorem nonbipartite_of_high {n : ℕ} (i j : Point → Fin n)
    (f : Word n → Four →ₗ[Bit] Bit)
    (hh : ∀ t : Point, 16 * (wordCount n : ℤ) <
      5 * ∑ v, if member t.1 v then ∑ x, value i j f x v else 0) :
    ¬ ∃ s : Fin n → Bool, ∀ v, s (i v) ≠ s (j v) := by
  rintro ⟨s, hs⟩
  have hi := total_gt_six_of_exteriors _ _ hh
  rw [Finset.sum_comm] at hi
  exact (not_lt_of_ge ((total_le_hits i j f).trans (bipartite_sum i j s hs))) hi

end Levine.CutSpace
