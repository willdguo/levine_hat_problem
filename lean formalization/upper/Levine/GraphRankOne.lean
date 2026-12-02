import Levine.GraphRankOneShapes
import Levine.GraphRankOneSigned
import Levine.GraphScreen

/-! Every loopless graph of a possible high observation has projected
cut-space rank at least two. All finite searches and matrix bounds used
in the rank-one case are checked by the kernel. -/

namespace Levine.GraphRankOne

open Anchor CutSpace QuotientBridge FiniteGame Finset
open scoped BigOperators Classical

private theorem every_shape (k : Fin 16) : Covered (canonical k) := by
  fin_cases k
  · exact shape0
  · exact shape1
  · exact shape2
  · exact shape3
  · exact shape4
  · exact shape5
  · exact shape6
  · exact shape7
  · exact shape8
  · exact shape9
  · exact shape10
  · exact shape11
  · exact shape12
  · exact shape13
  · exact shape14
  · exact shape15

private theorem mean_of_enumeration (W : Submodule Bit Coordinates) (a b : Fintype ↥W)
    (h : 2 * (∑ q ∈ @univ ↥W a, Quotient.leader q.val) < 7 * (Nat.card W : ℤ)) :
    2 * (∑ q ∈ @univ ↥W b, Quotient.leader q.val) < 7 * (@Fintype.card ↥W b : ℤ) := by
  have he : a = b := Subsingleton.elim _ _
  subst b
  simpa only [@Nat.card_eq_fintype_card _ a] using h

private theorem encoded_mean {n : ℕ} (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit)
    (hh : GraphRelabel.High i j f) :
    2 * QuotientBridge.rangeSum (projected i j) Quotient.leader <
    7 * (Nat.card (LinearMap.range (projected i j)) : ℤ) := by
  simpa only [section_leader_eq] using quotient_screen_of_distance i j (distance_screen i j f hh)

private theorem exclude_record {n : ℕ} (r : Fin 12) (s : List ℕ) (hr : s ∈ records r)
    (a b : Point → Fin n) (g : Word n → Four →ₗ[Bit] Bit) (hs : Carries s a b) :
    ¬ GraphRelabel.High a b g := by
  intro H
  obtain ⟨k,⟨rel⟩⟩ := normalize (r := r) (s := s) hr
  obtain ⟨a',b',g',hshape,hh'⟩ := transport (s := s) (t := canonical k) rel a b g hs H
  exact every_shape k a' b' g' hshape hh'

set_option maxHeartbeats 1500000 in
/-- Even if the selector depends on hats outside all fifteen edges,
a graph of quotient rank one cannot have all its exterior rows above
the required threshold. -/
theorem not_high {n : ℕ} (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit)
    (hd : ∀ v, i v ≠ j v) (hr : Module.finrank Bit (LinearMap.range (projected i j)) = 1) :
    ¬ GraphRelabel.High i j f := by
  intro hh
  have hm := encoded_mean i j f hh
  unfold QuotientBridge.rangeSum at hm
  obtain ⟨r,a,b,g,H,_,hats,hd',tag,hrecord,hcoded,_⟩ := high_records i j f hd hh hr
    (mean_of_enumeration (LinearMap.range (projected i j)) _ _ hm)
  exact exclude_record r (hats.map tag) hrecord a b g (carries_stars hats hd' tag a b hcoded) H

theorem two_le_rank {n : ℕ} (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit)
    (hd : ∀ v, i v ≠ j v) (hh : GraphRelabel.High i j f) :
    2 ≤ Module.finrank Bit (LinearMap.range (projected i j)) := by
  have hpos : 1 ≤ Module.finrank Bit (LinearMap.range (projected i j)) :=
    Submodule.one_le_finrank_iff.mpr (fun hz =>
    GraphScreen.projected_ne_zero i j f hh (LinearMap.range_eq_bot.mp hz))
  by_contra! h
  exact not_high i j f hd (by omega) hh

/-- In the original maximizing-anchor formulation, a loopless diagram of
rank at most one satisfies the sharp exterior cutoff. -/
theorem exterior_le_of_rank_le_one {n : ℕ} (hn : 0<n) (g : Strategy n)
    {T : Three →ₗ[Bit] Observations n} (hT : Maximizes (halfRange hn g) T)
    (y : Observations n) (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit)
    (hd : ∀ v, i v ≠ j v)
    (hr : ∀ v : Point, halfRange hn g ((extend T y) v.1) =
      (↑(∑ x, value i j f x v) : ℝ) / (wordCount n : ℝ))
    (hk : Module.finrank Bit (LinearMap.range (projected i j)) ≤ 1) :
    exterior (halfRange hn g) T y ≤ 16/5 := by
  by_contra! hh
  have h := two_le_rank i j f hd (exterior_budget_of_range_eq hn g hT y hh i j f hr)
  omega

end Levine.GraphRankOne
