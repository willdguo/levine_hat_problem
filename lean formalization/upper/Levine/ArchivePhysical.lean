import Levine.ArchivePhysicalBase
import Levine.RankEightIdentification
import Levine.Quotient.Archive.Complete
import Levine.Upper

/-! The verified orbit enumeration now supplies the quotient representatives
in the finite part of the upper-bound proof. A remaining physical-lift
certificate needs to treat only the published rows, and the rank-eight
row forces the stated tetrahedral or doubled-triangle core. -/

namespace Levine.ArchivePhysical

open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus
open private admissible from Levine.CensusStars

theorem representatives (W : Space) (lo : 2≤Module.finrank Bit W) (hi : Module.finrank Bit W≤8)
    (ok : Admissible W) :
    ∃ k : Fin (Archive.count (Module.finrank Bit W)), Orbit (decode (Archive.basis (Module.finrank Bit W) k.val)) W := by
  obtain ⟨k,hk,orb⟩ := Archive.representative W (by omega) hi ok
  exact ⟨⟨k,hk⟩,orb⟩

theorem terminalCoverage (checked : PhysicalLiftChecks) : Classification.TerminalCoverage :=
  terminal_of_physical representatives checked

theorem terminalCoverage_of_leaves
    (checked : ∀ r, 2≤r → r≤8 → ∀ b∈Archive.roster r, ∀ s∈CensusStars.signedLeaves b, CensusStars.leafChecked s) :
    Classification.TerminalCoverage :=
  CensusStars.terminalCoverage_of_leaves Archive.roster (fun r lo hi => Archive.complete r (by omega) hi) checked

/-- In rank eight the only admissible quotient row is the archived
representative with seven freely varying bits and four equal bits.
The parity argument applies to the same normalized physical vertices. -/
theorem rank_eight_core {n : ℕ} (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit)
    (dist : ∀ v,i v≠j v) (high : GraphRelabel.High i j f)
    (rank : Module.finrank Bit (LinearMap.range (projected i j))=8) :
    ∃ s ∈ CensusStars.signedLeaves (Archive.basis 8 0), ∃ c : GraphRelabel.Change,
    let I := c.head i j
    let J := c.head j i
    let edges := fun k => (I (RankEightIdentification.slot k),J (RankEightIdentification.slot k))
    s.Realizes I J ∧ LinearMap.range (projected I J)=decode (Archive.basis 8 0) ∧
      (Tetrahedron.Placed Tetrahedron.simplex edges ∨ Tetrahedron.Placed Tetrahedron.doubled edges) := by
  have adm := admissible i j f high
  obtain ⟨k,hk,orb⟩ := Archive.representative (LinearMap.range (projected i j))
    (by rw [rank]; decide) (by rw [rank]) adm
  rw [rank] at hk orb
  have hzero : k=0 := by have h := RankEightIdentification.roster.1; omega
  subst k
  obtain ⟨s,mem,c,realizes,image⟩ := normalize i j dist (Archive.basis 8 0) orb
  have hd (v : Point) : c.head i j v≠c.head j i v := by
    cases h : c.swap v <;> simp [GraphRelabel.Change.head,h,dist,Ne.symm (dist _)]
  exact ⟨s,mem,c,realizes,image,RankEightIdentification.physical_shapes _ _ hd image⟩

end Levine.ArchivePhysical

namespace Levine

/-- The remaining graph condition ranges only over physical lifts of
the checked quotient rosters. Its proof, together with the remaining
book prices, yields the bound for every almost-everywhere measurable
pair of hat strategies. -/
theorem unrestrictedUpperBound_of_archived_physical_lifts
    (graphs : ArchivePhysical.PhysicalLiftChecks)
    (mixedBooks : ∀ k ∈ Mixed.remainingBookTypes, Mixed.PriceAll k)
    (books : CorePrices.DistinctPairChecks (fun k => 4 ≤ k.val)) : UnrestrictedUpperBound :=
  unrestrictedUpperBound_of_finite (finiteUpperBound_of_familyCover (highFamilyCover_of_atlas
    (Classification.atlas_of_checks (ArchivePhysical.terminalCoverage graphs)
      (Mixed.mixedSevenExclusion_of_four_books mixedBooks) (CorePrices.productPrices_of_distinct_pairs books)
      SevenProduct.productPrices FiveHats.fiveHatAverages)))

end Levine
