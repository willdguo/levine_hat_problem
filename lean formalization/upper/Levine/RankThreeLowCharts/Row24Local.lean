import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart24SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart24SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart24SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart24SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart24SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart24SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart24SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart24SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart24SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart24SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart24SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart24SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart24SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart24SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart24SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart24SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart24SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart24SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart24SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart24SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart24SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart24SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart24SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart24SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart24SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart24SharedShards.Moves006
import Levine.RankThreeLowCharts.Replay0024

namespace Levine.RankThreeLowCharts.Chart24
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 24 0 = 16474 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 24 = 16918 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 2560 2782 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange4 pricesRange5) (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange9 pricesRange10) (SpaceCensus.CensusTable.join pricesRange11 (SpaceCensus.CensusTable.join pricesRange12 pricesRange13))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange14 pricesRange15) (SpaceCensus.CensusTable.join pricesRange16 (SpaceCensus.CensusTable.join pricesRange17 pricesRange18)))))

private theorem allMoves : Holds moveAndRange 16474 16918 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange3 movesRange4) (SpaceCensus.CensusTable.join movesRange5 movesRange6)))

private theorem localChecks (id : ℕ) (_ : address 24 id < 116067)
    (h : address 24 id < RankThreeLowData.upper 24) :
    moveTest (address 24 id) = true ∧
      let t := target (flat (address 24 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 24 id = address 24 0 + id := by simp only [address, Nat.add_zero]
  have lo : 16474 ≤ address 24 id := by rw [eq, start]; omega
  have hi : address 24 id < 16918 := by rwa [← stop]
  have paid := allMoves (address 24 id) lo hi
  change (moveTest (address 24 id) && decide
    (2560 ≤ target (flat (address 24 id)) ∧ target (flat (address 24 id)) < 2782)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked24Local : Checked (Archive.basis 3 24) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row24.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 24 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal24
    (row24.sound (by decide) tags24 terminal24 replay24) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index24.hits (RankThreeLowData.stars 24) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index24.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 24 localChecks id ordered f high


#print axioms checked24Local

end Levine.RankThreeLowCharts.Chart24
