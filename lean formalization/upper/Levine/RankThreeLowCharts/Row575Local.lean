import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart575SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart575SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart575SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart575SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart575SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart575SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart575SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart575SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart575SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart575SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart575SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart575SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart575SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart575SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart575SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart575SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart575SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart575SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart575SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart575SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart575SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart575SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart575SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart575SharedShards.Moves006
import Levine.RankThreeLowCharts.Replay0575

namespace Levine.RankThreeLowCharts.Chart575
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 575 0 = 85202 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 575 = 85603 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 34262 34466 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange4 pricesRange5) (SpaceCensus.CensusTable.join pricesRange6 pricesRange7))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange8 pricesRange9) (SpaceCensus.CensusTable.join pricesRange10 pricesRange11)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange12 pricesRange13) (SpaceCensus.CensusTable.join pricesRange14 (SpaceCensus.CensusTable.join pricesRange15 pricesRange16)))))

private theorem allMoves : Holds moveAndRange 85202 85603 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange3 movesRange4) (SpaceCensus.CensusTable.join movesRange5 movesRange6)))

private theorem localChecks (id : ℕ) (_ : address 575 id < 116067)
    (h : address 575 id < RankThreeLowData.upper 575) :
    moveTest (address 575 id) = true ∧
      let t := target (flat (address 575 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 575 id = address 575 0 + id := by simp only [address, Nat.add_zero]
  have lo : 85202 ≤ address 575 id := by rw [eq, start]; omega
  have hi : address 575 id < 85603 := by rwa [← stop]
  have paid := allMoves (address 575 id) lo hi
  change (moveTest (address 575 id) && decide
    (34262 ≤ target (flat (address 575 id)) ∧ target (flat (address 575 id)) < 34466)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked575Local : Checked (Archive.basis 3 575) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row575.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 575 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal575
    (row575.sound (by decide) tags575 terminal575 replay575) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index575.hits (RankThreeLowData.stars 575) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index575.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 575 localChecks id ordered f high


#print axioms checked575Local

end Levine.RankThreeLowCharts.Chart575
