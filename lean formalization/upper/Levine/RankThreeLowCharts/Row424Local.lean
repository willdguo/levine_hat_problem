import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart424SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart424SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart424SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart424SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart424SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart424SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart424SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart424SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart424SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart424SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart424SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart424SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart424SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart424SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart424SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart424SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart424SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart424SharedShards.Moves006
import Levine.RankThreeLowCharts.Replay0424

namespace Levine.RankThreeLowCharts.Chart424
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 424 0 = 67603 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 424 = 67995 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 23952 24078 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 (SpaceCensus.CensusTable.join pricesRange3 pricesRange4))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange5 (SpaceCensus.CensusTable.join pricesRange6 pricesRange7)) (SpaceCensus.CensusTable.join pricesRange8 (SpaceCensus.CensusTable.join pricesRange9 pricesRange10))))

private theorem allMoves : Holds moveAndRange 67603 67995 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange3 movesRange4) (SpaceCensus.CensusTable.join movesRange5 movesRange6)))

private theorem localChecks (id : ℕ) (_ : address 424 id < 116067)
    (h : address 424 id < RankThreeLowData.upper 424) :
    moveTest (address 424 id) = true ∧
      let t := target (flat (address 424 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 424 id = address 424 0 + id := by simp only [address, Nat.add_zero]
  have lo : 67603 ≤ address 424 id := by rw [eq, start]; omega
  have hi : address 424 id < 67995 := by rwa [← stop]
  have paid := allMoves (address 424 id) lo hi
  change (moveTest (address 424 id) && decide
    (23952 ≤ target (flat (address 424 id)) ∧ target (flat (address 424 id)) < 24078)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked424Local : Checked (Archive.basis 3 424) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row424.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 424 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal424
    (row424.sound (by decide) tags424 terminal424 replay424) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index424.hits (RankThreeLowData.stars 424) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index424.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 424 localChecks id ordered f high


#print axioms checked424Local

end Levine.RankThreeLowCharts.Chart424
