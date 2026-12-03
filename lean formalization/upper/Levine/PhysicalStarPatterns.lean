import Levine.PhysicalStarSections
import Levine.LowStarChart

/-! The search lists one mask per incident hat. Different hats may have
the same mask. Retaining that multiplicity lets us recover both ends of
every edge and the entire cut space of the physical graph. -/
namespace Levine.PhysicalStarPatterns

open Anchor CutSpace GraphReduction QuotientBridge PhysicalStarSections

def spanOf (s : List ℕ) : Submodule Bit (Point → Bit) :=
  Submodule.span Bit {c | ∃ t ∈ s, LowStarChart.star t = c}

private theorem star_eq {n : ℕ} (i j : Point → Fin n) (a : Fin n) (t : ℕ)
    (read : ∀ v : Fin 15, t.testBit v.val =
      (decide (a = i (numbered v)) != decide (a = j (numbered v)))) :
    LowStarChart.star t = RankSeven.star i j a := by
  funext v
  rw [LowStarChart.star, RankSeven.star, star_value, read, Equiv.apply_symm_apply]
  have bit : ∀ x y : Bool, (if x != y then 1 else 0 : Bit) =
      (if x then 1 else 0) + (if y then 1 else 0) := by decide
  simpa only [decide_eq_true_eq] using bit (decide (a = i v)) (decide (a = j v))

/-- A leaf whose displayed masks span a smaller space cannot describe
the actual endpoints. This also holds when the rule can see unused hats. -/
theorem cut_span {n : ℕ} {i j : Point → Fin n} {s : List ℕ} (p : LowStarChart.Pattern i j s) :
    LinearMap.range (cutMap i j) = spanOf s := by
  apply le_antisymm
  · rw [range_vertices]
    apply Submodule.span_le.mpr
    rintro _ ⟨a, rfl⟩
    by_cases h : a ∈ p.hats
    · apply Submodule.subset_span
      refine ⟨p.tag a, ?_, star_eq i j a _ (p.reads a)⟩
      exact Eq.mp (congrArg (fun xs : List ℕ => p.tag a ∈ xs) p.names)
        (List.mem_map_of_mem h)
    · have hz : cutMap i j (vertex a) = 0 := by
        funext v
        have hi : a ≠ i v := fun eq => h (eq ▸ (p.ends v).1)
        have hj : a ≠ j v := fun eq => h (eq ▸ (p.ends v).2)
        simp [star_value, hi, hj]
      change cutMap i j (vertex a) ∈ spanOf s
      rw [hz]
      exact Submodule.zero_mem _
  · apply Submodule.span_le.mpr
    rintro _ ⟨t, ht, rfl⟩
    rw [← p.names] at ht
    obtain ⟨a, _, rfl⟩ := List.mem_map.mp ht
    rw [star_eq i j a _ (p.reads a)]
    exact LinearMap.mem_range_self _ _

/-- On a physical graph it suffices to search masks satisfying the
neighboring-vertex test. Every accepted physical leaf spans its cut space. -/
theorem reconstructed {n : ℕ} (i j : Point → Fin n) (distinct : ∀ v, i v ≠ j v)
    (words : List ℕ) (small : ∀ t ∈ words, t < 2^15)
    (tags : ∀ a, ∃ t ∈ words, ∀ v : Fin 15, t.testBit v.val =
      (decide (a = i (numbered v)) != decide (a = j (numbered v))))
    (bySlot : ℕ → List ℕ)
    (cover : ∀ t ∈ words, Admissible (LinearMap.range (cutMap i j)) (LowStarChart.star t) →
      ∀ v < 15, t.testBit v = true → t &&& (2^v - 1) = 0 → t ∈ bySlot v)
    (accept : List ℕ → Bool) (pass : LowStarSearch.visit bySlot accept 30 0 0 15 0 [] = true) :
    ∃ s, accept s = true ∧ Nonempty (LowStarChart.Pattern i j s) ∧
      LinearMap.range (cutMap i j) = spanOf s := by
  classical
  let allowed := words.filter fun t => decide (Admissible (LinearMap.range (cutMap i j)) (LowStarChart.star t))
  choose tag member reads using tags
  have real (a : Fin n) : tag a ∈ allowed := by
    apply List.mem_filter.mpr
    refine ⟨member a, decide_eq_true ?_⟩
    rw [star_eq i j a _ (reads a)]
    exact star_admissible i j distinct a
  obtain ⟨hats, nd, checked, ends⟩ := StarSearch.order_physical_where i j distinct tag reads allowed
    (fun s => accept s = true) (fun a _ => real a) (fun t ht => small t (List.mem_filter.mp ht).1) (by
      intro xs len mem sz nz counts
      apply LowStarSearch.complete bySlot accept pass xs len _ sz nz counts
      intro t ht
      have both := List.mem_filter.mp (mem t ht)
      exact cover t both.1 (of_decide_eq_true both.2))
  let p : LowStarChart.Pattern i j (hats.map tag) := ⟨hats, tag, nd, rfl, reads, ends⟩
  exact ⟨hats.map tag, checked, ⟨p⟩, cut_span p⟩

end Levine.PhysicalStarPatterns
