import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart811SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart811SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart811SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart811SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart811SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart811SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart811SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart811SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart811SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart811SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart811SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart811SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart811SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart811SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart811SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart811SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart811SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart811SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart811SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart811SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart811SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart811SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart811SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart811SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart811SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart811SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart811SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart811SharedShards.Moves005
import Levine.RankThreeLowCharts.Replay0811

namespace Levine.RankThreeLowCharts.Chart811
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 811 0 = 97918 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 811 = 98297 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 41573 41830 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 (SpaceCensus.CensusTable.join pricesRange3 pricesRange4))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange5 (SpaceCensus.CensusTable.join pricesRange6 pricesRange7)) (SpaceCensus.CensusTable.join pricesRange8 (SpaceCensus.CensusTable.join pricesRange9 pricesRange10)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange11 pricesRange12) (SpaceCensus.CensusTable.join pricesRange13 (SpaceCensus.CensusTable.join pricesRange14 pricesRange15))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange16 (SpaceCensus.CensusTable.join pricesRange17 pricesRange18)) (SpaceCensus.CensusTable.join pricesRange19 (SpaceCensus.CensusTable.join pricesRange20 pricesRange21)))))

private theorem allMoves : Holds moveAndRange 97918 98297 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join movesRange3 (SpaceCensus.CensusTable.join movesRange4 movesRange5)))

private theorem localChecks (id : ℕ) (_ : address 811 id < 116067)
    (h : address 811 id < RankThreeLowData.upper 811) :
    moveTest (address 811 id) = true ∧
      let t := target (flat (address 811 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 811 id = address 811 0 + id := by simp only [address, Nat.add_zero]
  have lo : 97918 ≤ address 811 id := by rw [eq, start]; omega
  have hi : address 811 id < 98297 := by rwa [← stop]
  have paid := allMoves (address 811 id) lo hi
  change (moveTest (address 811 id) && decide
    (41573 ≤ target (flat (address 811 id)) ∧ target (flat (address 811 id)) < 41830)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked811Local : Checked (Archive.basis 3 811) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row811.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 811 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal811
    (row811.sound (by decide) tags811 terminal811 replay811) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index811.hits (RankThreeLowData.stars 811) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index811.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 811 localChecks id ordered f high


#print axioms checked811Local

end Levine.RankThreeLowCharts.Chart811
