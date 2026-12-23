import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart7SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart7SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart7SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart7SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart7SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart7SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart7SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart7SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart7SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart7SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart7SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart7SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart7SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart7SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart7SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart7SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart7SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart7SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart7SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart7SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart7SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart7SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart7SharedShards.Prices022
import Levine.RankThreeLowCharts.Chart7SharedShards.Prices023
import Levine.RankThreeLowCharts.Chart7SharedShards.Prices024
import Levine.RankThreeLowCharts.Chart7SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart7SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart7SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart7SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart7SharedShards.Moves004
import Levine.RankThreeLowCharts.Replay0007

namespace Levine.RankThreeLowCharts.Chart7
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 7 0 = 11250 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 7 = 11540 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 1346 1636 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join pricesRange3 (SpaceCensus.CensusTable.join pricesRange4 pricesRange5))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8)) (SpaceCensus.CensusTable.join pricesRange9 (SpaceCensus.CensusTable.join pricesRange10 pricesRange11)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange12 (SpaceCensus.CensusTable.join pricesRange13 pricesRange14)) (SpaceCensus.CensusTable.join pricesRange15 (SpaceCensus.CensusTable.join pricesRange16 pricesRange17))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange18 (SpaceCensus.CensusTable.join pricesRange19 pricesRange20)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange21 pricesRange22) (SpaceCensus.CensusTable.join pricesRange23 pricesRange24)))))

private theorem allMoves : Holds moveAndRange 11250 11540 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 (SpaceCensus.CensusTable.join movesRange3 movesRange4)))

private theorem localChecks (id : ℕ) (_ : address 7 id < 116067)
    (h : address 7 id < RankThreeLowData.upper 7) :
    moveTest (address 7 id) = true ∧
      let t := target (flat (address 7 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 7 id = address 7 0 + id := by simp only [address, Nat.add_zero]
  have lo : 11250 ≤ address 7 id := by rw [eq, start]; omega
  have hi : address 7 id < 11540 := by rwa [← stop]
  have paid := allMoves (address 7 id) lo hi
  change (moveTest (address 7 id) && decide
    (1346 ≤ target (flat (address 7 id)) ∧ target (flat (address 7 id)) < 1636)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked7Local : Checked (Archive.basis 3 7) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row7.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 7 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal7
    (row7.sound (by decide) tags7 terminal7 replay7) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index7.hits (RankThreeLowData.stars 7) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index7.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 7 localChecks id ordered f high


#print axioms checked7Local

end Levine.RankThreeLowCharts.Chart7
