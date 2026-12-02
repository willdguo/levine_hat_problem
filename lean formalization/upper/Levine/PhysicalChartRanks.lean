import Levine.UpperSeven

/-! A proof on the normalized graphs can test the actual player's rule
on any number of hats. An invertible change of the four formal coordinates
returns a listed record to the original strategy, preserving the order of
the two endpoints at every edge. -/

namespace Levine.PhysicalChartRanks

open Anchor CutSpace FiniteGame GraphRelabel QuotientBridge SpaceCensus ArchivePhysical
open private admissible from Levine.CensusStars
open private compose from Levine.CensusPruning
open private odd_change distinct_change from Levine.ArchivePhysicalBase

def Checked (b : Basis) : Prop := ∀ {n : ℕ} (i j : Point → Fin n), (∀ v,i v≠j v) → IsOdd i j →
  LinearMap.range (projected i j)=decode b → ∀ f : Word n → Four →ₗ[Bit] Bit,
    High i j f → VisibleCensus.Listed i j

theorem undo {n : ℕ} (i j : Point → Fin n) (c : Change)
    (listed : VisibleCensus.Listed (c.head i j) (c.head j i)) : VisibleCensus.Listed i j := by
  obtain ⟨t,ht,d,placed⟩ := listed
  obtain ⟨e,he⟩ := compose c d
  exact ⟨t,ht,e,by rw [he,he]; exact placed⟩

theorem terminal (charts : ∀ r,2≤r → r≤7 → ∀ k : Fin (Archive.count r), Checked (Archive.basis r k.val)) :
    Classification.TerminalCoverage := by
  intro n i j f hd odd
  dsimp only
  intro lo hi high
  let R := LinearMap.range (projected i j)
  have seven := RankEight.Physical.rank_le_seven i j hd f high
  obtain ⟨k,orb⟩ := ArchivePhysical.representatives R lo hi (admissible i j f high)
  obtain ⟨s,_,c,_,image⟩ := ArchivePhysical.normalize i j hd _ orb
  exact undo i j c (charts _ lo seven k _ _ (distinct_change c i j hd) (odd_change c i j odd) image
    (c.selector f) (high_change c i j f high))

end Levine.PhysicalChartRanks
