import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart261SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart261SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart261SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart261SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart261SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart261SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart261SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart261SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart261SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart261SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart261SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart261SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart261SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart261SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart261SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart261SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart261SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart261SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart261SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart261SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart261SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart261SharedShards.Moves007
import Levine.RankThreeLowCharts.Replay0261

namespace Levine.RankThreeLowCharts.Chart261
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 261 0 = 51918 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 261 = 52408 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 17787 17945 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange3 pricesRange4) (SpaceCensus.CensusTable.join pricesRange5 pricesRange6))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange7 (SpaceCensus.CensusTable.join pricesRange8 pricesRange9)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange10 pricesRange11) (SpaceCensus.CensusTable.join pricesRange12 pricesRange13))))

private theorem allMoves : Holds moveAndRange 51918 52408 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 movesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange4 movesRange5) (SpaceCensus.CensusTable.join movesRange6 movesRange7)))

private theorem localChecks (id : ℕ) (_ : address 261 id < 116067)
    (h : address 261 id < RankThreeLowData.upper 261) :
    moveTest (address 261 id) = true ∧
      let t := target (flat (address 261 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 261 id = address 261 0 + id := by simp only [address, Nat.add_zero]
  have lo : 51918 ≤ address 261 id := by rw [eq, start]; omega
  have hi : address 261 id < 52408 := by rwa [← stop]
  have paid := allMoves (address 261 id) lo hi
  change (moveTest (address 261 id) && decide
    (17787 ≤ target (flat (address 261 id)) ∧ target (flat (address 261 id)) < 17945)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked261Local : Checked (Archive.basis 3 261) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row261.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 261 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal261
    (row261.sound (by decide) tags261 terminal261 replay261) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index261.hits (RankThreeLowData.stars 261) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index261.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 261 localChecks id ordered f high


#print axioms checked261Local

end Levine.RankThreeLowCharts.Chart261
