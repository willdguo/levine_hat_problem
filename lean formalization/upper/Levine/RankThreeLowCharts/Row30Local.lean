import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart30SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart30SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart30SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart30SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart30SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart30SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart30SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart30SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart30SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart30SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart30SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart30SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart30SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart30SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart30SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart30SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart30SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart30SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart30SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart30SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart30SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart30SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart30SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart30SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart30SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart30SharedShards.Moves013
import Levine.RankThreeLowCharts.Replay0030

namespace Levine.RankThreeLowCharts.Chart30
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 30 0 = 17326 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 30 = 18208 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 2916 3051 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join pricesRange3 (SpaceCensus.CensusTable.join pricesRange4 pricesRange5))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8)) (SpaceCensus.CensusTable.join pricesRange9 (SpaceCensus.CensusTable.join pricesRange10 pricesRange11))))

private theorem allMoves : Holds moveAndRange 17326 18208 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange3 movesRange4) (SpaceCensus.CensusTable.join movesRange5 movesRange6))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange7 (SpaceCensus.CensusTable.join movesRange8 movesRange9)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange10 movesRange11) (SpaceCensus.CensusTable.join movesRange12 movesRange13))))

private theorem localChecks (id : ℕ) (_ : address 30 id < 116067)
    (h : address 30 id < RankThreeLowData.upper 30) :
    moveTest (address 30 id) = true ∧
      let t := target (flat (address 30 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 30 id = address 30 0 + id := by simp only [address, Nat.add_zero]
  have lo : 17326 ≤ address 30 id := by rw [eq, start]; omega
  have hi : address 30 id < 18208 := by rwa [← stop]
  have paid := allMoves (address 30 id) lo hi
  change (moveTest (address 30 id) && decide
    (2916 ≤ target (flat (address 30 id)) ∧ target (flat (address 30 id)) < 3051)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked30Local : Checked (Archive.basis 3 30) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row30.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 30 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal30
    (row30.sound (by decide) tags30 terminal30 replay30) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index30.hits (RankThreeLowData.stars 30) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index30.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 30 localChecks id ordered f high


#print axioms checked30Local

end Levine.RankThreeLowCharts.Chart30
