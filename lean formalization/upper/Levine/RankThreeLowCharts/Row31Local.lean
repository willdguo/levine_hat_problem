import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart31SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart31SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart31SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart31SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart31SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart31SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart31SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart31SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart31SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart31SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart31SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart31SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart31SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart31SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart31SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart31SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart31SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart31SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart31SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart31SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart31SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart31SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart31SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart31SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart31SharedShards.Moves009
import Levine.RankThreeLowCharts.Replay0031

namespace Levine.RankThreeLowCharts.Chart31
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 31 0 = 18208 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 31 = 18819 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 3051 3225 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange3 pricesRange4) (SpaceCensus.CensusTable.join pricesRange5 pricesRange6))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange7 pricesRange8) (SpaceCensus.CensusTable.join pricesRange9 pricesRange10)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange11 pricesRange12) (SpaceCensus.CensusTable.join pricesRange13 pricesRange14))))

private theorem allMoves : Holds moveAndRange 18208 18819 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 (SpaceCensus.CensusTable.join movesRange3 movesRange4))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange5 movesRange6) (SpaceCensus.CensusTable.join movesRange7 (SpaceCensus.CensusTable.join movesRange8 movesRange9))))

private theorem localChecks (id : ℕ) (_ : address 31 id < 116067)
    (h : address 31 id < RankThreeLowData.upper 31) :
    moveTest (address 31 id) = true ∧
      let t := target (flat (address 31 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 31 id = address 31 0 + id := by simp only [address, Nat.add_zero]
  have lo : 18208 ≤ address 31 id := by rw [eq, start]; omega
  have hi : address 31 id < 18819 := by rwa [← stop]
  have paid := allMoves (address 31 id) lo hi
  change (moveTest (address 31 id) && decide
    (3051 ≤ target (flat (address 31 id)) ∧ target (flat (address 31 id)) < 3225)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked31Local : Checked (Archive.basis 3 31) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row31.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 31 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal31
    (row31.sound (by decide) tags31 terminal31 replay31) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index31.hits (RankThreeLowData.stars 31) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index31.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 31 localChecks id ordered f high


#print axioms checked31Local

end Levine.RankThreeLowCharts.Chart31
