import Levine.RankThreeSingleMarks
import Levine.PhysicalCutMaskCoordinates
import Levine.RankFiveMass
import Levine.SingleMarkedCharts

/-! A rank-three representative in this table has quotient mass at
least 26. This leaves cut ranks six and seven. The comparison then
checks the full space and every hyperplane whose normal has a nonzero
simplex component. -/
namespace Levine.RankThreeMasks
open Anchor CutSpace QuotientBridge SpaceCensus PhysicalCutMasks PhysicalChartRanks
open private lookupCost lookup_eq from Levine.RankFiveMass

set_option maxRecDepth 65536
set_option maxHeartbeats 0

private def priceTest (k : ℕ) :=
  if choice k=0 then true else
    decide (26≤lookupCost (Archive.basis 3 k) 0) &&
    SingleMarkedCharts.passes guard matrix (field k) (marks k)

private theorem dimension : ∀ a : FourSubspaces.Index,
    PhysicalMaskRanks.allowed 3 26 (7-(FourSubspaces.basis a).length)=true →
    (FourSubspaces.basis a).length≤1 := by decide +kernel

private theorem guard_read (b : GraphicMinor.Codes.Code 7)
    (h : b=0 ∨ ∃ s≠0,∃ u : GraphicMinor.Codes.Code 3,b=SingleCutMasks.normalIndex s u) :
    guard.testBit (32*b.val+31)=true := by
  rcases h with rfl | ⟨s,notZero,u,rfl⟩
  · exact zero_guard
  · exact normal_guard s notZero u

theorem checked_row (k : Fin (Archive.count 3)) (used : choice k.val≠0)
    (table : SpaceCensus.CensusTable.Holds MarkedCutTable.verifiedTest 0 32768)
    (ok : priceTest k.val=true) : Checked (Archive.basis 3 k.val) := by
  simp only [priceTest,if_neg used,Bool.and_eq_true,decide_eq_true_eq] at ok
  obtain ⟨size,test⟩ := ok
  have pivots := Archive.dims3 k.val (Nat.zero_le _) k.isLt
  have heavy : (26:ℤ)≤mass (decode (Archive.basis 3 k.val)) := by
    rw [lookup_eq,←Packed.cost_value] at size
    rw [PhysicalLeaderMass.packed_mass pivots]
    exact_mod_cast size
  intro n i j distinct odd image f high
  exact SingleMarkedCharts.checked normalWord word_columns zero_word guard guard_read matrix matrix_read
    (field k.val) (field_read k.val) (field_small k.val) table (Archive.dim_of_rank pivots) 26 heavy dimension
    (by decide) (marks k.val) test i j distinct odd image f high

end Levine.RankThreeMasks
