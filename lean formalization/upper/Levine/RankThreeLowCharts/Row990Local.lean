import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart990SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart990SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart990SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart990SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart990SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart990SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart990SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart990SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart990SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart990SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart990SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart990SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart990SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart990SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart990SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart990SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart990SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart990SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart990SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart990SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart990SharedShards.Moves005
import Levine.RankThreeLowCharts.Replay0990

namespace Levine.RankThreeLowCharts.Chart990
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 990 0 = 103284 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 990 = 103626 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 44648 44826 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange3 pricesRange4) (SpaceCensus.CensusTable.join pricesRange5 pricesRange6))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange7 pricesRange8) (SpaceCensus.CensusTable.join pricesRange9 pricesRange10)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange11 pricesRange12) (SpaceCensus.CensusTable.join pricesRange13 pricesRange14))))

private theorem allMoves : Holds moveAndRange 103284 103626 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join movesRange3 (SpaceCensus.CensusTable.join movesRange4 movesRange5)))

private theorem localChecks (id : ℕ) (_ : address 990 id < 116067)
    (h : address 990 id < RankThreeLowData.upper 990) :
    moveTest (address 990 id) = true ∧
      let t := target (flat (address 990 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 990 id = address 990 0 + id := by simp only [address, Nat.add_zero]
  have lo : 103284 ≤ address 990 id := by rw [eq, start]; omega
  have hi : address 990 id < 103626 := by rwa [← stop]
  have paid := allMoves (address 990 id) lo hi
  change (moveTest (address 990 id) && decide
    (44648 ≤ target (flat (address 990 id)) ∧ target (flat (address 990 id)) < 44826)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked990Local : Checked (Archive.basis 3 990) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row990.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 990 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal990
    (row990.sound (by decide) tags990 terminal990 replay990) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index990.hits (RankThreeLowData.stars 990) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index990.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 990 localChecks id ordered f high


#print axioms checked990Local

end Levine.RankThreeLowCharts.Chart990
