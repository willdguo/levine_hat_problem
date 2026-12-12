import Levine.ChartWalshBranch
import Levine.ChartWalshCache

/-! Transfer a search over partial lifts to the actual physical cut space.
The choice of a price is allowed to depend on the terminal prefix. -/
namespace Levine.ChartWalsh

open Anchor Quotient QuotientBridge RankSeven RankSeven.Ambient
open scoped BigOperators Classical

theorem nonnegative_of_visit {r : ℕ} {ι : Type} (T : Submodule Bit (Cube (r+4)))
    (cover : T ⊔ LinearMap.range (formal r) = ⊤)
    (p : FourSubspaces.Index) (image : PhysicalFourierBounds.Image T p)
    (gain lower : ι → ℕ → ℤ) (cache : ∀ a, cacheOK r (gain a) (lower a) = true)
    (paid : List ℕ → Bool)
    (sound : ∀ path, paid path = true →
      ∃ a, 0 ≤ ∑ s ∈ Spectrum.syndromes p, cachedFloor r (lower a) path s)
    (tested : visit p paid r [] = true) :
    ∃ a, 0 ≤ ∑ x : T, gain a (encode x.val) := by
  let fits := fun path => Matches T path ∧ path.length ≤ r
  have step (path : List ℕ) (h : fits path) (lt : path.length < r) :
      ∃ a ∈ choices p, fits (a::path) := by
    obtain ⟨a, mem, next⟩ := extend T cover p image path h.1 lt
    exact ⟨a, mem, next, lt⟩
  obtain ⟨path, ⟨hit, len⟩, ok⟩ :=
    visit_sound r p paid fits ⟨empty_matches T, Nat.zero_le _⟩ step tested
  obtain ⟨a, bound⟩ := sound path ok
  exact ⟨a, nonnegative_at T cover p image path hit (gain a)
    (bound.trans (Finset.sum_le_sum (fun s _ => cached_le (cache a) path len s)))⟩

end Levine.ChartWalsh
