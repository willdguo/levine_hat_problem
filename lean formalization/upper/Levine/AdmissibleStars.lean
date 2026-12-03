import Levine.PhysicalStarSections
import Levine.WeightedStarCount

/-! A list of candidate vertex stars can be tested before finding the two
ends of each edge. The genuine stars span the cut space. In a graph with
an odd cycle there are also enough distinct stars to impose a weighted
degree inequality on any list containing them. -/
namespace Levine.PhysicalStarSections

open Anchor CutSpace FiniteGame QuotientBridge GraphReduction RankSeven Finset
open WeightedStarCount (degree)
open scoped Classical BigOperators

def Covers (S : Submodule Bit (Point → Bit)) (C : Finset (Point → Bit)) : Prop :=
  ∀ c ∈ S, c ≠ 0 → Admissible S c → c ∈ C

private theorem contains {n : ℕ} (i j : Point → Fin n) (d : ∀ v, i v ≠ j v)
    {C : Finset (Point → Bit)} (cover : Covers (LinearMap.range (cutMap i j)) C) :
    stars i j ⊆ C := by
  intro c hc
  obtain ⟨nonzero, member⟩ := mem_erase.mp hc
  obtain ⟨a, _, rfl⟩ := mem_image.mp member
  exact cover _ (LinearMap.mem_range_self _ (vertex a)) nonzero (star_admissible i j d a)

/-- The candidate stars must generate every physical cut. -/
theorem span_candidates {n : ℕ} (i j : Point → Fin n) (d : ∀ v, i v ≠ j v)
    {C : Finset (Point → Bit)} (cover : Covers (LinearMap.range (cutMap i j)) C) :
    LinearMap.range (cutMap i j) ≤ Submodule.span Bit (C : Set (Point → Bit)) := by
  rw [range_vertices]
  apply Submodule.span_le.mpr
  rintro _ ⟨a, rfl⟩
  by_cases hz : star i j a = 0
  · change star i j a ∈ _
    rw [hz]
    exact Submodule.zero_mem _
  · exact Submodule.subset_span
      (cover _ (LinearMap.mem_range_self _ (vertex a)) hz (star_admissible i j d a))

/-- Each edge has two endpoints. If the list contains too few low-degree
stars, its remaining stars use more edge weight than the graph has. -/
theorem degree_budget {n : ℕ} (i j : Point → Fin n) (d : ∀ v, i v ≠ j v)
    (odd : ¬ ∃ side : Fin n → Bool, ∀ v, side (i v) ≠ side (j v))
    {C : Finset (Point → Bit)} (cover : Covers (LinearMap.range (cutMap i j)) C)
    (w : Fin 15 → ℕ) (t : ℕ) :
    ((Module.finrank Bit (LinearMap.range (cutMap i j)) : ℤ) + 1) * t ≤
      2 * (∑ v, (w v : ℤ)) + ∑ c ∈ C, max 0 ((t : ℤ) - degree w c) := by
  have rank : (Module.finrank Bit (LinearMap.range (cutMap i j)) : ℤ) + 1 ≤ (stars i j).card := by
    exact_mod_cast stars_card i j d odd
  have per (c : Point → Bit) : (t : ℤ) ≤ degree w c + max 0 ((t : ℤ) - degree w c) := by
    have h := le_max_right (0 : ℤ) ((t : ℤ) - degree w c)
    omega
  have total := sum_le_sum (s := stars i j) (fun c _ => per c)
  simp only [sum_const, nsmul_eq_mul, sum_add_distrib] at total
  have losses := sum_le_sum_of_subset_of_nonneg (f := fun c => max 0 ((t : ℤ) - degree w c))
    (contains i j d cover) (fun c _ _ => le_max_left _ _)
  linarith only [mul_le_mul_of_nonneg_right rank (Nat.cast_nonneg t), total, losses,
    WeightedStarCount.handshake i j d w]

end Levine.PhysicalStarSections
