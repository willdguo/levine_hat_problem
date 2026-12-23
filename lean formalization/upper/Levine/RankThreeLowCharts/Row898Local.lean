import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart898SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart898SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart898SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart898SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart898SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart898SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart898SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart898SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart898SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart898SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart898SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart898SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart898SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart898SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart898SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart898SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart898SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart898SharedShards.Moves005
import Levine.RankThreeLowCharts.Replay0898

namespace Levine.RankThreeLowCharts.Chart898
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 898 0 = 100847 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 898 = 101215 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 43436 43578 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join pricesRange3 (SpaceCensus.CensusTable.join pricesRange4 pricesRange5))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8)) (SpaceCensus.CensusTable.join pricesRange9 (SpaceCensus.CensusTable.join pricesRange10 pricesRange11))))

private theorem allMoves : Holds moveAndRange 100847 101215 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join movesRange3 (SpaceCensus.CensusTable.join movesRange4 movesRange5)))

private theorem localChecks (id : ℕ) (_ : address 898 id < 116067)
    (h : address 898 id < RankThreeLowData.upper 898) :
    moveTest (address 898 id) = true ∧
      let t := target (flat (address 898 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 898 id = address 898 0 + id := by simp only [address, Nat.add_zero]
  have lo : 100847 ≤ address 898 id := by rw [eq, start]; omega
  have hi : address 898 id < 101215 := by rwa [← stop]
  have paid := allMoves (address 898 id) lo hi
  change (moveTest (address 898 id) && decide
    (43436 ≤ target (flat (address 898 id)) ∧ target (flat (address 898 id)) < 43578)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked898Local : Checked (Archive.basis 3 898) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row898.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 898 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal898
    (row898.sound (by decide) tags898 terminal898 replay898) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index898.hits (RankThreeLowData.stars 898) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index898.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 898 localChecks id ordered f high


#print axioms checked898Local

end Levine.RankThreeLowCharts.Chart898
