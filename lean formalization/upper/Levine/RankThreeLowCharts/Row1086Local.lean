import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart1086SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1086SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1086SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1086SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1086SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1086SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart1086SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart1086SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart1086SharedShards.Moves003
import Levine.RankThreeLowCharts.Replay1086

namespace Levine.RankThreeLowCharts.Chart1086
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 1086 0 = 108759 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1086 = 108973 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 45721 45777 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 (SpaceCensus.CensusTable.join pricesRange3 pricesRange4)))

private theorem allMoves : Holds moveAndRange 108759 108973 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 movesRange3))

private theorem localChecks (id : ℕ) (_ : address 1086 id < 116067)
    (h : address 1086 id < RankThreeLowData.upper 1086) :
    moveTest (address 1086 id) = true ∧
      let t := target (flat (address 1086 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 1086 id = address 1086 0 + id := by simp only [address, Nat.add_zero]
  have lo : 108759 ≤ address 1086 id := by rw [eq, start]; omega
  have hi : address 1086 id < 108973 := by rwa [← stop]
  have paid := allMoves (address 1086 id) lo hi
  change (moveTest (address 1086 id) && decide
    (45721 ≤ target (flat (address 1086 id)) ∧ target (flat (address 1086 id)) < 45777)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked1086Local : Checked (Archive.basis 3 1086) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1086.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1086 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1086
    (row1086.sound (by decide) tags1086 terminal1086 replay1086) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1086.hits (RankThreeLowData.stars 1086) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1086.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 1086 localChecks id ordered f high


#print axioms checked1086Local

end Levine.RankThreeLowCharts.Chart1086
