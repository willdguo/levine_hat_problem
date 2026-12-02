import Levine.Ordered
import Levine.Bipartite
import Levine.GraphScreen
import Levine.QuotientCoding
import Levine.Quotient.Rank

/-! A necessary condition on every chart of a possible counterexample.
The ordered witnesses chosen here depend only on the observed word,
including at a tie. -/

namespace Levine

open Finset FiniteGame Anchor CutSpace QuotientBridge
open scoped BigOperators Classical

private theorem rank_of_image_screen {V : Type*} [AddCommGroup V] [Module Bit V] [Fintype V]
    (F : V →ₗ[Bit] Quotient.Q)
    (h : 2 * QuotientBridge.rangeSum F Quotient.leader < 7 * (Nat.card (LinearMap.range F) : ℤ)) :
    Module.finrank Bit (LinearMap.range F) ≤ 8 := by
  unfold QuotientBridge.rangeSum at h
  exact Quotient.rank_le_eight_of_enumeration (LinearMap.range F) _ h

/-- At any high extension of any maximizing anchor of any high finite
strategy, its actual ordered graph is loopless and nonbipartite. The
image of its cut space in the simplex quotient has dimension 1 through 8. -/
theorem high_chart_screen {n : ℕ} (hn : 0 < n) (g : Strategy n) (hg : 2/5 < bestValue hn g)
    {T : Three →ₗ[Bit] Observations n} (hT : Maximizes (halfRange hn g) T)
    (y : Observations n) (hy : 16/5 < exterior (halfRange hn g) T y) :
    let hn₂ := Ordered.two_of_high hn g hg
    let S := extend T y
    let i := fun v : Point => Ordered.firstHat hn₂ g (S v.1)
    let j := fun v : Point => Ordered.secondHat hn₂ g (S v.1)
    let W := LinearMap.range (projected i j)
    (∀ v, i v ≠ j v) ∧ (¬ ∃ side : Fin n → Bool, ∀ v, side (i v) ≠ side (j v)) ∧
      1 ≤ Module.finrank Bit W ∧ Module.finrank Bit W ≤ 8 := by
  let hn₂ := Ordered.two_of_high hn g hg
  let S := extend T y
  let i := fun v : Point => Ordered.firstHat hn₂ g (S v.1)
  let j := fun v : Point => Ordered.secondHat hn₂ g (S v.1)
  let f := fun x : Word n => selectedLabel S (g x)
  let F := projected i j
  have hgap := Ordered.range_eq hn₂ g S
  have h := exterior_budget_of_range_eq hn g hT y hy i j f hgap
  have hmean := encoded_screen_of_range_eq hn g hT y hy i j f hgap
  refine ⟨fun v => Ordered.distinct hn₂ g (S v.1), nonbipartite_of_high i j f h, ?_, ?_⟩
  · exact Submodule.one_le_finrank_iff.mpr (fun hz =>
      GraphScreen.projected_ne_zero i j f h (LinearMap.range_eq_bot.mp hz))
  · exact rank_of_image_screen F hmean

end Levine
