import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart284SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart284SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart284SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart284SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart284SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart284SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart284SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart284SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart284SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart284SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart284SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart284SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart284SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart284SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart284SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart284SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart284SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart284SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart284SharedShards.Moves006
import Levine.RankThreeLowCharts.Replay0284

namespace Levine.RankThreeLowCharts.Chart284
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 284 0 = 56929 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 284 = 57327 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 18850 18987 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join pricesRange3 (SpaceCensus.CensusTable.join pricesRange4 pricesRange5))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8)) (SpaceCensus.CensusTable.join pricesRange9 (SpaceCensus.CensusTable.join pricesRange10 pricesRange11))))

private theorem allMoves : Holds moveAndRange 56929 57327 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange3 movesRange4) (SpaceCensus.CensusTable.join movesRange5 movesRange6)))

private theorem localChecks (id : ℕ) (_ : address 284 id < 116067)
    (h : address 284 id < RankThreeLowData.upper 284) :
    moveTest (address 284 id) = true ∧
      let t := target (flat (address 284 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 284 id = address 284 0 + id := by simp only [address, Nat.add_zero]
  have lo : 56929 ≤ address 284 id := by rw [eq, start]; omega
  have hi : address 284 id < 57327 := by rwa [← stop]
  have paid := allMoves (address 284 id) lo hi
  change (moveTest (address 284 id) && decide
    (18850 ≤ target (flat (address 284 id)) ∧ target (flat (address 284 id)) < 18987)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked284Local : Checked (Archive.basis 3 284) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row284.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 284 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal284
    (row284.sound (by decide) tags284 terminal284 replay284) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index284.hits (RankThreeLowData.stars 284) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index284.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 284 localChecks id ordered f high


#print axioms checked284Local

end Levine.RankThreeLowCharts.Chart284
