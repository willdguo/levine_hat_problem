import Levine.RankSevenStars

/-! In a graph with parallel edges, two slots have the same cut coordinate
precisely when they join the same unordered pair of hats. On the edges at
one vertex, the star at a neighboring vertex singles out that whole pair.
This gives a necessary condition on a candidate for a physical vertex star. -/
namespace Levine.PhysicalStarSections

open Anchor CutSpace GraphReduction QuotientBridge RankSeven
open scoped Classical

def sameColumn (S : Submodule Bit (Point → Bit)) (v w : Point) : Prop :=
  ∀ c∈S, c v=c w

private theorem star_at {n : ℕ} (i j : Point → Fin n) (d : ∀ v,i v≠j v) (a : Fin n) (w : Point) :
    star i j a w = if a=i w ∨ a=j w then 1 else 0 := by
  split
  next h => exact (by decide : ∀ x : Bit,x≠0 → x=1) _ ((star_support i j d a w).mpr h)
  next h => by_contra nonzero; exact h ((star_support i j d a w).mp nonzero)

private theorem same_ends {n : ℕ} (i j : Point → Fin n) (d : ∀ v,i v≠j v) (v w : Point) :
    sameColumn (LinearMap.range (cutMap i j)) v w ↔
      (i v=i w ∧ j v=j w) ∨ (i v=j w ∧ j v=i w) := by
  constructor
  · intro h
    have hit (a) (ha : a=i v ∨ a=j v) : a=i w ∨ a=j w := by
      have eq := h (star i j a) (LinearMap.mem_range_self _ (vertex a))
      rw [star_at i j d a v,star_at i j d a w,if_pos ha] at eq
      by_contra no
      rw [if_neg no] at eq
      exact one_ne_zero eq
    rcases hit (i v) (Or.inl rfl) with h1 | h1 <;>
      rcases hit (j v) (Or.inr rfl) with h2 | h2
    · exact (d v (h1.trans h2.symm)).elim
    · exact Or.inl ⟨h1,h2⟩
    · exact Or.inr ⟨h1,h2⟩
    · exact (d v (h1.trans h2.symm)).elim
  · intro hw c hc
    obtain ⟨x,rfl⟩ := hc
    change x (i v)+x (j v) = x (i w)+x (j w)
    rcases hw with ⟨h1,h2⟩ | ⟨h1,h2⟩ <;> rw [h1,h2]
    exact add_comm _ _

def Admissible (S : Submodule Bit (Point → Bit)) (c : Point → Bit) : Prop :=
  ∀ v,c v=1 → ∃ t∈S, ∀ w, c w=1 → (t w=1 ↔ sameColumn S v w)

/-- On every incident edge the cut belonging to the other endpoint
isolates its parallel class within the proposed star. -/
theorem star_admissible {n : ℕ} (i j : Point → Fin n) (d : ∀ v,i v≠j v) (a : Fin n) :
    Admissible (LinearMap.range (cutMap i j)) (star i j a) := by
  have edge (a : Fin n) (w : Point) : star i j a w=1 ↔ a=i w ∨ a=j w := by
    rw [star_at i j d]
    split <;> simp_all
  intro v hv
  rcases (edge a v).mp hv with h | h
  · subst a
    refine ⟨star i j (j v),LinearMap.mem_range_self _ (vertex _),fun w hw => ?_⟩
    rw [edge,same_ends i j d]
    have one := (edge (i v) w).mp hw
    have diff := d v
    have other := d w
    aesop
  · subst a
    refine ⟨star i j (i v),LinearMap.mem_range_self _ (vertex _),fun w hw => ?_⟩
    rw [edge,same_ends i j d]
    have one := (edge (j v) w).mp hw
    have diff := d v
    have other := d w
    aesop

end Levine.PhysicalStarSections
