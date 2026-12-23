import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart478SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart478SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart478SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart478SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart478SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart478SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart478SharedShards.Moves001
import Levine.RankThreeLowCharts.Replay0478

namespace Levine.RankThreeLowCharts.Chart478
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 478 0 = 76707 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 478 = 76817 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 29184 29239 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 (SpaceCensus.CensusTable.join pricesRange3 pricesRange4)))

private theorem allMoves : Holds moveAndRange 76707 76817 :=
  (SpaceCensus.CensusTable.join movesRange0 movesRange1)

private theorem localChecks (id : ℕ) (_ : address 478 id < 116067)
    (h : address 478 id < RankThreeLowData.upper 478) :
    moveTest (address 478 id) = true ∧
      let t := target (flat (address 478 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 478 id = address 478 0 + id := by simp only [address, Nat.add_zero]
  have lo : 76707 ≤ address 478 id := by rw [eq, start]; omega
  have hi : address 478 id < 76817 := by rwa [← stop]
  have paid := allMoves (address 478 id) lo hi
  change (moveTest (address 478 id) && decide
    (29184 ≤ target (flat (address 478 id)) ∧ target (flat (address 478 id)) < 29239)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked478Local : Checked (Archive.basis 3 478) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row478.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 478 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal478
    (row478.sound (by decide) tags478 terminal478 replay478) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index478.hits (RankThreeLowData.stars 478) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index478.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 478 localChecks id ordered f high


#print axioms checked478Local

end Levine.RankThreeLowCharts.Chart478
