import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart59SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart59SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart59SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart59SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart59SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart59SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart59SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart59SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart59SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart59SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart59SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart59SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart59SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart59SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart59SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart59SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart59SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart59SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart59SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart59SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart59SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart59SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart59SharedShards.Prices022
import Levine.RankThreeLowCharts.Chart59SharedShards.Prices023
import Levine.RankThreeLowCharts.Chart59SharedShards.Prices024
import Levine.RankThreeLowCharts.Chart59SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart59SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart59SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart59SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart59SharedShards.Moves004
import Levine.RankThreeLowCharts.Replay0059

namespace Levine.RankThreeLowCharts.Chart59
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 59 0 = 26903 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 59 = 27193 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 6184 6474 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join pricesRange3 (SpaceCensus.CensusTable.join pricesRange4 pricesRange5))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8)) (SpaceCensus.CensusTable.join pricesRange9 (SpaceCensus.CensusTable.join pricesRange10 pricesRange11)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange12 (SpaceCensus.CensusTable.join pricesRange13 pricesRange14)) (SpaceCensus.CensusTable.join pricesRange15 (SpaceCensus.CensusTable.join pricesRange16 pricesRange17))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange18 (SpaceCensus.CensusTable.join pricesRange19 pricesRange20)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange21 pricesRange22) (SpaceCensus.CensusTable.join pricesRange23 pricesRange24)))))

private theorem allMoves : Holds moveAndRange 26903 27193 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 (SpaceCensus.CensusTable.join movesRange3 movesRange4)))

private theorem localChecks (id : ℕ) (_ : address 59 id < 116067)
    (h : address 59 id < RankThreeLowData.upper 59) :
    moveTest (address 59 id) = true ∧
      let t := target (flat (address 59 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 59 id = address 59 0 + id := by simp only [address, Nat.add_zero]
  have lo : 26903 ≤ address 59 id := by rw [eq, start]; omega
  have hi : address 59 id < 27193 := by rwa [← stop]
  have paid := allMoves (address 59 id) lo hi
  change (moveTest (address 59 id) && decide
    (6184 ≤ target (flat (address 59 id)) ∧ target (flat (address 59 id)) < 6474)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked59Local : Checked (Archive.basis 3 59) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row59.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 59 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal59
    (row59.sound (by decide) tags59 terminal59 replay59) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index59.hits (RankThreeLowData.stars 59) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index59.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 59 localChecks id ordered f high


#print axioms checked59Local

end Levine.RankThreeLowCharts.Chart59
