import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart707SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart707SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart707SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart707SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart707SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart707SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart707SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart707SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart707SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart707SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart707SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart707SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart707SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart707SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart707SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart707SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart707SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart707SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart707SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart707SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart707SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart707SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart707SharedShards.Moves005
import Levine.RankThreeLowCharts.Replay0707

namespace Levine.RankThreeLowCharts.Chart707
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 707 0 = 91536 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 707 = 91914 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 38089 38284 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange4 pricesRange5) (SpaceCensus.CensusTable.join pricesRange6 pricesRange7))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange8 pricesRange9) (SpaceCensus.CensusTable.join pricesRange10 pricesRange11)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange12 pricesRange13) (SpaceCensus.CensusTable.join pricesRange14 (SpaceCensus.CensusTable.join pricesRange15 pricesRange16)))))

private theorem allMoves : Holds moveAndRange 91536 91914 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join movesRange3 (SpaceCensus.CensusTable.join movesRange4 movesRange5)))

private theorem localChecks (id : ℕ) (_ : address 707 id < 116067)
    (h : address 707 id < RankThreeLowData.upper 707) :
    moveTest (address 707 id) = true ∧
      let t := target (flat (address 707 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 707 id = address 707 0 + id := by simp only [address, Nat.add_zero]
  have lo : 91536 ≤ address 707 id := by rw [eq, start]; omega
  have hi : address 707 id < 91914 := by rwa [← stop]
  have paid := allMoves (address 707 id) lo hi
  change (moveTest (address 707 id) && decide
    (38089 ≤ target (flat (address 707 id)) ∧ target (flat (address 707 id)) < 38284)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked707Local : Checked (Archive.basis 3 707) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row707.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 707 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal707
    (row707.sound (by decide) tags707 terminal707 replay707) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index707.hits (RankThreeLowData.stars 707) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index707.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 707 localChecks id ordered f high


#print axioms checked707Local

end Levine.RankThreeLowCharts.Chart707
