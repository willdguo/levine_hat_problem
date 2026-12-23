import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart195SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart195SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart195SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart195SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart195SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart195SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart195SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart195SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart195SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart195SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart195SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart195SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart195SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart195SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart195SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart195SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart195SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart195SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart195SharedShards.Moves003
import Levine.RankThreeLowCharts.Replay0195

namespace Levine.RankThreeLowCharts.Chart195
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 195 0 = 44135 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 195 = 44385 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 16122 16300 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange3 pricesRange4) (SpaceCensus.CensusTable.join pricesRange5 pricesRange6))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange7 pricesRange8) (SpaceCensus.CensusTable.join pricesRange9 pricesRange10)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange11 pricesRange12) (SpaceCensus.CensusTable.join pricesRange13 pricesRange14))))

private theorem allMoves : Holds moveAndRange 44135 44385 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 movesRange3))

private theorem localChecks (id : ℕ) (_ : address 195 id < 116067)
    (h : address 195 id < RankThreeLowData.upper 195) :
    moveTest (address 195 id) = true ∧
      let t := target (flat (address 195 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 195 id = address 195 0 + id := by simp only [address, Nat.add_zero]
  have lo : 44135 ≤ address 195 id := by rw [eq, start]; omega
  have hi : address 195 id < 44385 := by rwa [← stop]
  have paid := allMoves (address 195 id) lo hi
  change (moveTest (address 195 id) && decide
    (16122 ≤ target (flat (address 195 id)) ∧ target (flat (address 195 id)) < 16300)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked195Local : Checked (Archive.basis 3 195) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row195.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 195 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal195
    (row195.sound (by decide) tags195 terminal195 replay195) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index195.hits (RankThreeLowData.stars 195) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index195.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 195 localChecks id ordered f high


#print axioms checked195Local

end Levine.RankThreeLowCharts.Chart195
