import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart434SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart434SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart434SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart434SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart434SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart434SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart434SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart434SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart434SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart434SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart434SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart434SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart434SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart434SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart434SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart434SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart434SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart434SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart434SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart434SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart434SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart434SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart434SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart434SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart434SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart434SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart434SharedShards.Moves006
import Levine.RankThreeLowCharts.Replay0434

namespace Levine.RankThreeLowCharts.Chart434
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 434 0 = 69026 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 434 = 69466 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 24347 24581 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 (SpaceCensus.CensusTable.join pricesRange3 pricesRange4))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange5 pricesRange6) (SpaceCensus.CensusTable.join pricesRange7 (SpaceCensus.CensusTable.join pricesRange8 pricesRange9)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange10 pricesRange11) (SpaceCensus.CensusTable.join pricesRange12 (SpaceCensus.CensusTable.join pricesRange13 pricesRange14))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange15 pricesRange16) (SpaceCensus.CensusTable.join pricesRange17 (SpaceCensus.CensusTable.join pricesRange18 pricesRange19)))))

private theorem allMoves : Holds moveAndRange 69026 69466 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange3 movesRange4) (SpaceCensus.CensusTable.join movesRange5 movesRange6)))

private theorem localChecks (id : ℕ) (_ : address 434 id < 116067)
    (h : address 434 id < RankThreeLowData.upper 434) :
    moveTest (address 434 id) = true ∧
      let t := target (flat (address 434 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 434 id = address 434 0 + id := by simp only [address, Nat.add_zero]
  have lo : 69026 ≤ address 434 id := by rw [eq, start]; omega
  have hi : address 434 id < 69466 := by rwa [← stop]
  have paid := allMoves (address 434 id) lo hi
  change (moveTest (address 434 id) && decide
    (24347 ≤ target (flat (address 434 id)) ∧ target (flat (address 434 id)) < 24581)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked434Local : Checked (Archive.basis 3 434) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row434.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 434 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal434
    (row434.sound (by decide) tags434 terminal434 replay434) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index434.hits (RankThreeLowData.stars 434) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index434.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 434 localChecks id ordered f high


#print axioms checked434Local

end Levine.RankThreeLowCharts.Chart434
