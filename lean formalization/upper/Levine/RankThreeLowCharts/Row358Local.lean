import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart358SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart358SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart358SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart358SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart358SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart358SharedShards.Moves001
import Levine.RankThreeLowCharts.Replay0358

namespace Levine.RankThreeLowCharts.Chart358
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 358 0 = 62388 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 358 = 62467 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 21127 21169 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3))

private theorem allMoves : Holds moveAndRange 62388 62467 :=
  (SpaceCensus.CensusTable.join movesRange0 movesRange1)

private theorem localChecks (id : ℕ) (_ : address 358 id < 116067)
    (h : address 358 id < RankThreeLowData.upper 358) :
    moveTest (address 358 id) = true ∧
      let t := target (flat (address 358 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 358 id = address 358 0 + id := by simp only [address, Nat.add_zero]
  have lo : 62388 ≤ address 358 id := by rw [eq, start]; omega
  have hi : address 358 id < 62467 := by rwa [← stop]
  have paid := allMoves (address 358 id) lo hi
  change (moveTest (address 358 id) && decide
    (21127 ≤ target (flat (address 358 id)) ∧ target (flat (address 358 id)) < 21169)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked358Local : Checked (Archive.basis 3 358) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row358.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 358 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal358
    (row358.sound (by decide) tags358 terminal358 replay358) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index358.hits (RankThreeLowData.stars 358) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index358.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 358 localChecks id ordered f high


#print axioms checked358Local

end Levine.RankThreeLowCharts.Chart358
