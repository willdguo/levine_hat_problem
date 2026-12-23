import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart414SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart414SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart414SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart414SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart414SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart414SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart414SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart414SharedShards.Moves002
import Levine.RankThreeLowCharts.Replay0414

namespace Levine.RankThreeLowCharts.Chart414
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 414 0 = 67447 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 414 = 67603 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 23897 23952 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 (SpaceCensus.CensusTable.join pricesRange3 pricesRange4)))

private theorem allMoves : Holds moveAndRange 67447 67603 :=
  (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2))

private theorem localChecks (id : ℕ) (_ : address 414 id < 116067)
    (h : address 414 id < RankThreeLowData.upper 414) :
    moveTest (address 414 id) = true ∧
      let t := target (flat (address 414 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 414 id = address 414 0 + id := by simp only [address, Nat.add_zero]
  have lo : 67447 ≤ address 414 id := by rw [eq, start]; omega
  have hi : address 414 id < 67603 := by rwa [← stop]
  have paid := allMoves (address 414 id) lo hi
  change (moveTest (address 414 id) && decide
    (23897 ≤ target (flat (address 414 id)) ∧ target (flat (address 414 id)) < 23952)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked414Local : Checked (Archive.basis 3 414) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row414.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 414 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal414
    (row414.sound (by decide) tags414 terminal414 replay414) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index414.hits (RankThreeLowData.stars 414) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index414.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 414 localChecks id ordered f high


#print axioms checked414Local

end Levine.RankThreeLowCharts.Chart414
