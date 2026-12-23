import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart305SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart305SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart305SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart305SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart305SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart305SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart305SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart305SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart305SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart305SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart305SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart305SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart305SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart305SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart305SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart305SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart305SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart305SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart305SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart305SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart305SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart305SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart305SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart305SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart305SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart305SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart305SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart305SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart305SharedShards.Moves006
import Levine.RankThreeLowCharts.Replay0305

namespace Levine.RankThreeLowCharts.Chart305
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 305 0 = 59303 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 305 = 59698 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 19549 19809 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 (SpaceCensus.CensusTable.join pricesRange3 pricesRange4))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange5 (SpaceCensus.CensusTable.join pricesRange6 pricesRange7)) (SpaceCensus.CensusTable.join pricesRange8 (SpaceCensus.CensusTable.join pricesRange9 pricesRange10)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange11 pricesRange12) (SpaceCensus.CensusTable.join pricesRange13 (SpaceCensus.CensusTable.join pricesRange14 pricesRange15))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange16 (SpaceCensus.CensusTable.join pricesRange17 pricesRange18)) (SpaceCensus.CensusTable.join pricesRange19 (SpaceCensus.CensusTable.join pricesRange20 pricesRange21)))))

private theorem allMoves : Holds moveAndRange 59303 59698 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange3 movesRange4) (SpaceCensus.CensusTable.join movesRange5 movesRange6)))

private theorem localChecks (id : ℕ) (_ : address 305 id < 116067)
    (h : address 305 id < RankThreeLowData.upper 305) :
    moveTest (address 305 id) = true ∧
      let t := target (flat (address 305 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 305 id = address 305 0 + id := by simp only [address, Nat.add_zero]
  have lo : 59303 ≤ address 305 id := by rw [eq, start]; omega
  have hi : address 305 id < 59698 := by rwa [← stop]
  have paid := allMoves (address 305 id) lo hi
  change (moveTest (address 305 id) && decide
    (19549 ≤ target (flat (address 305 id)) ∧ target (flat (address 305 id)) < 19809)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked305Local : Checked (Archive.basis 3 305) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row305.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 305 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal305
    (row305.sound (by decide) tags305 terminal305 replay305) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index305.hits (RankThreeLowData.stars 305) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index305.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 305 localChecks id ordered f high


#print axioms checked305Local

end Levine.RankThreeLowCharts.Chart305
