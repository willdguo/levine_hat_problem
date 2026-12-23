import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart483SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart483SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart483SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart483SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart483SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart483SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart483SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart483SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart483SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart483SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart483SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart483SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart483SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart483SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart483SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart483SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart483SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart483SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart483SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart483SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart483SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart483SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart483SharedShards.Moves005
import Levine.RankThreeLowCharts.Replay0483

namespace Levine.RankThreeLowCharts.Chart483
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 483 0 = 77291 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 483 = 77631 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 29476 29672 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange4 pricesRange5) (SpaceCensus.CensusTable.join pricesRange6 pricesRange7))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange8 pricesRange9) (SpaceCensus.CensusTable.join pricesRange10 pricesRange11)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange12 pricesRange13) (SpaceCensus.CensusTable.join pricesRange14 (SpaceCensus.CensusTable.join pricesRange15 pricesRange16)))))

private theorem allMoves : Holds moveAndRange 77291 77631 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join movesRange3 (SpaceCensus.CensusTable.join movesRange4 movesRange5)))

private theorem localChecks (id : ℕ) (_ : address 483 id < 116067)
    (h : address 483 id < RankThreeLowData.upper 483) :
    moveTest (address 483 id) = true ∧
      let t := target (flat (address 483 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 483 id = address 483 0 + id := by simp only [address, Nat.add_zero]
  have lo : 77291 ≤ address 483 id := by rw [eq, start]; omega
  have hi : address 483 id < 77631 := by rwa [← stop]
  have paid := allMoves (address 483 id) lo hi
  change (moveTest (address 483 id) && decide
    (29476 ≤ target (flat (address 483 id)) ∧ target (flat (address 483 id)) < 29672)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked483Local : Checked (Archive.basis 3 483) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row483.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 483 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal483
    (row483.sound (by decide) tags483 terminal483 replay483) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index483.hits (RankThreeLowData.stars 483) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index483.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 483 localChecks id ordered f high


#print axioms checked483Local

end Levine.RankThreeLowCharts.Chart483
