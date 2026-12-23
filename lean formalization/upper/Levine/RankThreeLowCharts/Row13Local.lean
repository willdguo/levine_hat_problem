import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart13SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart13SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart13SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart13SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart13SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart13SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart13SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart13SharedShards.Moves002
import Levine.RankThreeLowCharts.Replay0013

namespace Levine.RankThreeLowCharts.Chart13
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 13 0 = 12811 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 13 = 12996 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 1860 1914 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 (SpaceCensus.CensusTable.join pricesRange3 pricesRange4)))

private theorem allMoves : Holds moveAndRange 12811 12996 :=
  (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2))

private theorem localChecks (id : ℕ) (_ : address 13 id < 116067)
    (h : address 13 id < RankThreeLowData.upper 13) :
    moveTest (address 13 id) = true ∧
      let t := target (flat (address 13 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 13 id = address 13 0 + id := by simp only [address, Nat.add_zero]
  have lo : 12811 ≤ address 13 id := by rw [eq, start]; omega
  have hi : address 13 id < 12996 := by rwa [← stop]
  have paid := allMoves (address 13 id) lo hi
  change (moveTest (address 13 id) && decide
    (1860 ≤ target (flat (address 13 id)) ∧ target (flat (address 13 id)) < 1914)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked13Local : Checked (Archive.basis 3 13) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row13.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 13 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal13
    (row13.sound (by decide) tags13 terminal13 replay13) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index13.hits (RankThreeLowData.stars 13) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index13.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 13 localChecks id ordered f high


#print axioms checked13Local

end Levine.RankThreeLowCharts.Chart13
