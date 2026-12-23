import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart1075SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1075SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1075SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1075SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1075SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1075SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1075SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1075SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1075SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1075SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1075SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1075SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1075SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1075SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1075SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart1075SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart1075SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart1075SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart1075SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart1075SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart1075SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart1075SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart1075SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart1075SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart1075SharedShards.Moves006
import Levine.RankThreeLowCharts.Replay1075

namespace Levine.RankThreeLowCharts.Chart1075
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 1075 0 = 108335 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1075 = 108749 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 45509 45716 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange4 pricesRange5) (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange9 pricesRange10) (SpaceCensus.CensusTable.join pricesRange11 pricesRange12)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange13 pricesRange14) (SpaceCensus.CensusTable.join pricesRange15 (SpaceCensus.CensusTable.join pricesRange16 pricesRange17)))))

private theorem allMoves : Holds moveAndRange 108335 108749 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange3 movesRange4) (SpaceCensus.CensusTable.join movesRange5 movesRange6)))

private theorem localChecks (id : ℕ) (_ : address 1075 id < 116067)
    (h : address 1075 id < RankThreeLowData.upper 1075) :
    moveTest (address 1075 id) = true ∧
      let t := target (flat (address 1075 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 1075 id = address 1075 0 + id := by simp only [address, Nat.add_zero]
  have lo : 108335 ≤ address 1075 id := by rw [eq, start]; omega
  have hi : address 1075 id < 108749 := by rwa [← stop]
  have paid := allMoves (address 1075 id) lo hi
  change (moveTest (address 1075 id) && decide
    (45509 ≤ target (flat (address 1075 id)) ∧ target (flat (address 1075 id)) < 45716)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked1075Local : Checked (Archive.basis 3 1075) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1075.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1075 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1075
    (row1075.sound (by decide) tags1075 terminal1075 replay1075) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1075.hits (RankThreeLowData.stars 1075) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1075.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 1075 localChecks id ordered f high


#print axioms checked1075Local

end Levine.RankThreeLowCharts.Chart1075
