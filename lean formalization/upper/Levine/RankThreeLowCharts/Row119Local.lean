import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart119SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart119SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart119SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart119SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart119SharedShards.Moves000
import Levine.RankThreeLowCharts.Replay0119

namespace Levine.RankThreeLowCharts.Chart119
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 119 0 = 37573 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 119 = 37631 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 11157 11200 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3))

private theorem allMoves : Holds moveAndRange 37573 37631 :=
  movesRange0

private theorem localChecks (id : ℕ) (_ : address 119 id < 116067)
    (h : address 119 id < RankThreeLowData.upper 119) :
    moveTest (address 119 id) = true ∧
      let t := target (flat (address 119 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 119 id = address 119 0 + id := by simp only [address, Nat.add_zero]
  have lo : 37573 ≤ address 119 id := by rw [eq, start]; omega
  have hi : address 119 id < 37631 := by rwa [← stop]
  have paid := allMoves (address 119 id) lo hi
  change (moveTest (address 119 id) && decide
    (11157 ≤ target (flat (address 119 id)) ∧ target (flat (address 119 id)) < 11200)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked119Local : Checked (Archive.basis 3 119) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row119.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 119 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal119
    (row119.sound (by decide) tags119 terminal119 replay119) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index119.hits (RankThreeLowData.stars 119) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index119.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 119 localChecks id ordered f high


#print axioms checked119Local

end Levine.RankThreeLowCharts.Chart119
