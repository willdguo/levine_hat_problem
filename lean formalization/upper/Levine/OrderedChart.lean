import Levine.Ordered

namespace Levine.OrderedChart

open Anchor FiniteGame CutSpace
open scoped BigOperators

/-- The same pair is chosen every time an observation occurs. With at
least two hats, a tied pair still has distinct endpoints. -/
noncomputable def atWord {n : ℕ} (hn : 0 < n) (g : Strategy n) (u : Observations n) :
    Fin n × Fin n :=
  if h : 2 ≤ n then (Ordered.firstHat h g u, Ordered.secondHat h g u)
  else (bestResponse hn g (physicalWord n u), bestResponse hn g (FiniteGame.flip (physicalWord n u)))

noncomputable def head {n : ℕ} (hn : 0 < n) (g : Strategy n) (S : Four →ₗ[Bit] Observations n)
    (v : Point) := (atWord hn g (S v.1)).1

noncomputable def tail {n : ℕ} (hn : 0 < n) (g : Strategy n) (S : Four →ₗ[Bit] Observations n)
    (v : Point) := (atWord hn g (S v.1)).2

theorem ordered {n : ℕ} (hn : 2 ≤ n) (g : Strategy n) (u : Observations n) :
    atWord (by omega) g u = (Ordered.firstHat hn g u, Ordered.secondHat hn g u) := by
  simp [atWord,hn]

theorem range_eq {n : ℕ} (hn : 0 < n) (g : Strategy n) (S : Four →ₗ[Bit] Observations n) (v : Point) :
    halfRange hn g (S v.1) = (↑(∑ x, value (head hn g S) (tail hn g S)
      (fun x => selectedLabel S (g x)) x v) : ℝ) / wordCount n := by
  by_cases h : 2 ≤ n
  · have hi : head hn g S = fun w => Ordered.firstHat h g (S w.1) := by
      funext w
      simp [head,atWord,h]
    have hj : tail hn g S = fun w => Ordered.secondHat h g (S w.1) := by
      funext w
      simp [tail,atWord,h]
    rw [hi,hj]
    exact Ordered.range_eq h g S v
  · have hi : head hn g S = CutSpace.head hn g S := by
      funext w
      simp [head,atWord,h,CutSpace.head]
    have hj : tail hn g S = CutSpace.tail hn g S := by
      funext w
      simp [tail,atWord,h,CutSpace.tail]
    rw [hi,hj]
    exact range_eq_value hn g S v

end Levine.OrderedChart
