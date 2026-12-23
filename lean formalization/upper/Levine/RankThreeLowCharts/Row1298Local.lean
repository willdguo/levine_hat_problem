import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart1298SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1298SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1298SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1298SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1298SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1298SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1298SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1298SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1298SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1298SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1298SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1298SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1298SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1298SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1298SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart1298SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart1298SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart1298SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart1298SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart1298SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart1298SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart1298SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart1298SharedShards.Prices022
import Levine.RankThreeLowCharts.Chart1298SharedShards.Prices023
import Levine.RankThreeLowCharts.Chart1298SharedShards.Prices024
import Levine.RankThreeLowCharts.Chart1298SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart1298SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart1298SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart1298SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart1298SharedShards.Moves004
import Levine.RankThreeLowCharts.Replay1298

namespace Levine.RankThreeLowCharts.Chart1298
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 1298 0 = 112731 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1298 = 113021 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 48547 48837 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join pricesRange3 (SpaceCensus.CensusTable.join pricesRange4 pricesRange5))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8)) (SpaceCensus.CensusTable.join pricesRange9 (SpaceCensus.CensusTable.join pricesRange10 pricesRange11)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange12 (SpaceCensus.CensusTable.join pricesRange13 pricesRange14)) (SpaceCensus.CensusTable.join pricesRange15 (SpaceCensus.CensusTable.join pricesRange16 pricesRange17))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange18 (SpaceCensus.CensusTable.join pricesRange19 pricesRange20)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange21 pricesRange22) (SpaceCensus.CensusTable.join pricesRange23 pricesRange24)))))

private theorem allMoves : Holds moveAndRange 112731 113021 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 (SpaceCensus.CensusTable.join movesRange3 movesRange4)))

private theorem localChecks (id : ℕ) (_ : address 1298 id < 116067)
    (h : address 1298 id < RankThreeLowData.upper 1298) :
    moveTest (address 1298 id) = true ∧
      let t := target (flat (address 1298 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 1298 id = address 1298 0 + id := by simp only [address, Nat.add_zero]
  have lo : 112731 ≤ address 1298 id := by rw [eq, start]; omega
  have hi : address 1298 id < 113021 := by rwa [← stop]
  have paid := allMoves (address 1298 id) lo hi
  change (moveTest (address 1298 id) && decide
    (48547 ≤ target (flat (address 1298 id)) ∧ target (flat (address 1298 id)) < 48837)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked1298Local : Checked (Archive.basis 3 1298) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1298.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1298 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1298
    (row1298.sound (by decide) tags1298 terminal1298 replay1298) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1298.hits (RankThreeLowData.stars 1298) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1298.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 1298 localChecks id ordered f high


#print axioms checked1298Local

end Levine.RankThreeLowCharts.Chart1298
