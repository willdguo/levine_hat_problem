import Levine.RankSevenFrequencyTree
import Levine.RankSevenGenuineSpectrum

namespace Levine.RankSeven.TetrahedralRows

open Anchor Quotient RankEight.Fourier SpaceCensus SpaceCensus.Packed Finset
open scoped BigOperators Classical

def Mean (a : Fin 16) (s : Fin 3) := ∀ (T : Submodule Bit Q),
  T⊔LinearMap.range (Ambient.formal 7)=⊤ → (∑ x:T,score a s x.val)≤6*(Fintype.card T:ℤ)

theorem mean_of_tree (a : Fin 16) (s : Fin 3) (q : List ℕ) (offset : ℕ) (t : FrequencyTree.Tree)
    (coeffs : ∀ x,FrequencyTree.score q offset x=coefficient (score a s) x)
    (ok : FrequencyTree.check q offset FrequencyTree.startMask 12288 [0] t=true) : Mean a s := by
  intro T cover
  by_contra! high
  have lower := required T (score a s) high
  have upper := FrequencyTree.bound cover t ok
  simp only [coeffs] at upper
  norm_num at lower
  exact (not_lt_of_ge upper) lower

end Levine.RankSeven.TetrahedralRows
