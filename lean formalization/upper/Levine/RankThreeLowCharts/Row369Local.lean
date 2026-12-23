import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart369SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart369SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart369SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart369SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart369SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart369SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart369SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart369SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart369SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart369SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart369SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart369SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart369SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart369SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart369SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart369SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart369SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart369SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart369SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart369SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart369SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart369SharedShards.Moves004
import Levine.RankThreeLowCharts.Replay0369

namespace Levine.RankThreeLowCharts.Chart369
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 369 0 = 63382 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 369 = 63668 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 21671 21869 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange4 pricesRange5) (SpaceCensus.CensusTable.join pricesRange6 pricesRange7))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange8 pricesRange9) (SpaceCensus.CensusTable.join pricesRange10 pricesRange11)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange12 pricesRange13) (SpaceCensus.CensusTable.join pricesRange14 (SpaceCensus.CensusTable.join pricesRange15 pricesRange16)))))

private theorem allMoves : Holds moveAndRange 63382 63668 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 (SpaceCensus.CensusTable.join movesRange3 movesRange4)))

private theorem localChecks (id : ℕ) (_ : address 369 id < 116067)
    (h : address 369 id < RankThreeLowData.upper 369) :
    moveTest (address 369 id) = true ∧
      let t := target (flat (address 369 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 369 id = address 369 0 + id := by simp only [address, Nat.add_zero]
  have lo : 63382 ≤ address 369 id := by rw [eq, start]; omega
  have hi : address 369 id < 63668 := by rwa [← stop]
  have paid := allMoves (address 369 id) lo hi
  change (moveTest (address 369 id) && decide
    (21671 ≤ target (flat (address 369 id)) ∧ target (flat (address 369 id)) < 21869)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked369Local : Checked (Archive.basis 3 369) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row369.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 369 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal369
    (row369.sound (by decide) tags369 terminal369 replay369) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index369.hits (RankThreeLowData.stars 369) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index369.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 369 localChecks id ordered f high


#print axioms checked369Local

end Levine.RankThreeLowCharts.Chart369
