import Levine.ChartWalshVerified
import Levine.ChartWalshBank
import Levine.RankSevenFifteen.Models
import Levine.RankSevenFifteen.Sound
import Levine.RankSevenFifteen.SmallImages
import Levine.RankSevenFifteen.Cache0
import Levine.RankSevenFifteen.Cache1
import Levine.RankSevenFifteen.Cache2
import Levine.RankSevenFifteen.Cache3
import Levine.RankSevenFifteen.Cache4
import Levine.RankSevenFifteen.Cache5
import Levine.RankSevenFifteen.Cache6

namespace Levine.RankSeven.Fifteen

set_option maxHeartbeats 1600000
set_option maxRecDepth 65536
set_option Elab.async false

open Anchor CutSpace QuotientBridge SpaceCensus ChartWalsh
open private high_allowed from Levine.PhysicalMaskRanks
open private lookupCost lookup_eq from Levine.RankFiveMass

private theorem caches (a : Fin 7) : cacheOK 7 (gain a) (lower a) = true := by
  fin_cases a
  · exact Cache0.verified
  · exact Cache1.verified
  · exact Cache2.verified
  · exact Cache3.verified
  · exact Cache4.verified
  · exact Cache5.verified
  · exact Cache6.verified

private theorem cost : (436 : ℤ) ≤ mass (decode (Archive.basis 7 15)) := by
  have h : 436 ≤ lookupCost (Archive.basis 7 15) 0 := by decide +kernel
  rw [lookup_eq, ← SpaceCensus.Packed.cost_value] at h
  rw [PhysicalLeaderMass.packed_mass (Archive.dims7 15 (Nat.zero_le _) (by decide))]
  exact_mod_cast h

private theorem cut_rank (d : ℕ) (h : PhysicalMaskRanks.allowed 7 436 d = true) : 8 ≤ d := by
  by_contra! lt
  have no : ∀ i : Fin 8, PhysicalMaskRanks.allowed 7 436 i.val = false := by decide +kernel
  exact Bool.noConfusion ((no ⟨d,lt⟩).symm.trans h)

/-- Every possible cut space has an annihilator of dimension at most three.
The smaller images have already been checked. -/
theorem checked_of_planes
    (planes : ∀ p : FourSubspaces.Index, 51 ≤ p.val → p.val < 66 → covered p = true) :
    PhysicalChartRanks.Checked (Archive.basis 7 15) := by
  intro n i j distinct odd image f high
  have rank : Module.finrank Bit (decode (Archive.basis 7 15)) = 7 :=
    Archive.dim_of_rank (Archive.dims7 15 (Nat.zero_le _) (by decide))
  have dim := cut_rank _ (high_allowed i j distinct odd image rank 436 cost f high)
  obtain ⟨p, hp, allowed⟩ := ChartWalshPrice.admissible_image distinct odd image rank 436 cost high
  have valid : p.val < 66 := by
    by_contra! bad
    have bound : p.val < 67 := p.isLt
    have top : p = 66 := Fin.ext (by change p.val = 66; omega)
    subst p
    revert allowed
    decide +kernel
  have tested : covered p = true := by
    rcases lt_or_ge p.val 51 with small | large
    · exact small_images p small
    · exact planes p large valid
  obtain ⟨a, sum⟩ := nonnegative_of_visit _ (Ambient.covers i j image rank) p hp
    gain lower caches (paid p) (exists_paid p) tested
  exact (Models.excludes i j distinct odd image dim a sum f high).elim

end Levine.RankSeven.Fifteen
