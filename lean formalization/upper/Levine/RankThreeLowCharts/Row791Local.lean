import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart791SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart791SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart791SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart791SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart791SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart791SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart791SharedShards.Moves001
import Levine.RankThreeLowCharts.Replay0791

namespace Levine.RankThreeLowCharts.Chart791
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 791 0 = 96787 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 791 = 96873 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 41144 41200 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 (SpaceCensus.CensusTable.join pricesRange3 pricesRange4)))

private theorem allMoves : Holds moveAndRange 96787 96873 :=
  (SpaceCensus.CensusTable.join movesRange0 movesRange1)

private theorem localChecks (id : ℕ) (_ : address 791 id < 116067)
    (h : address 791 id < RankThreeLowData.upper 791) :
    moveTest (address 791 id) = true ∧
      let t := target (flat (address 791 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 791 id = address 791 0 + id := by simp only [address, Nat.add_zero]
  have lo : 96787 ≤ address 791 id := by rw [eq, start]; omega
  have hi : address 791 id < 96873 := by rwa [← stop]
  have paid := allMoves (address 791 id) lo hi
  change (moveTest (address 791 id) && decide
    (41144 ≤ target (flat (address 791 id)) ∧ target (flat (address 791 id)) < 41200)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked791Local : Checked (Archive.basis 3 791) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row791.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 791 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal791
    (row791.sound (by decide) tags791 terminal791 replay791) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index791.hits (RankThreeLowData.stars 791) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index791.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 791 localChecks id ordered f high


#print axioms checked791Local

end Levine.RankThreeLowCharts.Chart791
