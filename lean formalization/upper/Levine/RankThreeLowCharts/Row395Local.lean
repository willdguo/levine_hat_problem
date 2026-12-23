import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart395SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart395SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart395SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart395SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart395SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart395SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart395SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart395SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart395SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart395SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart395SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart395SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart395SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart395SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart395SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart395SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart395SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart395SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart395SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart395SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart395SharedShards.Moves005
import Levine.RankThreeLowCharts.Replay0395

namespace Levine.RankThreeLowCharts.Chart395
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 395 0 = 66378 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 395 = 66722 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 23334 23506 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange3 pricesRange4) (SpaceCensus.CensusTable.join pricesRange5 pricesRange6))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange7 pricesRange8) (SpaceCensus.CensusTable.join pricesRange9 pricesRange10)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange11 pricesRange12) (SpaceCensus.CensusTable.join pricesRange13 pricesRange14))))

private theorem allMoves : Holds moveAndRange 66378 66722 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join movesRange3 (SpaceCensus.CensusTable.join movesRange4 movesRange5)))

private theorem localChecks (id : ℕ) (_ : address 395 id < 116067)
    (h : address 395 id < RankThreeLowData.upper 395) :
    moveTest (address 395 id) = true ∧
      let t := target (flat (address 395 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 395 id = address 395 0 + id := by simp only [address, Nat.add_zero]
  have lo : 66378 ≤ address 395 id := by rw [eq, start]; omega
  have hi : address 395 id < 66722 := by rwa [← stop]
  have paid := allMoves (address 395 id) lo hi
  change (moveTest (address 395 id) && decide
    (23334 ≤ target (flat (address 395 id)) ∧ target (flat (address 395 id)) < 23506)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked395Local : Checked (Archive.basis 3 395) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row395.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 395 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal395
    (row395.sound (by decide) tags395 terminal395 replay395) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index395.hits (RankThreeLowData.stars 395) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index395.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 395 localChecks id ordered f high


#print axioms checked395Local

end Levine.RankThreeLowCharts.Chart395
