import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart766SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart766SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart766SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart766SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart766SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart766SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart766SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart766SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart766SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart766SharedShards.Moves005
import Levine.RankThreeLowCharts.Replay0766

namespace Levine.RankThreeLowCharts.Chart766
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 766 0 = 94263 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 766 = 94623 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 40061 40106 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3))

private theorem allMoves : Holds moveAndRange 94263 94623 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join movesRange3 (SpaceCensus.CensusTable.join movesRange4 movesRange5)))

private theorem localChecks (id : ℕ) (_ : address 766 id < 116067)
    (h : address 766 id < RankThreeLowData.upper 766) :
    moveTest (address 766 id) = true ∧
      let t := target (flat (address 766 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 766 id = address 766 0 + id := by simp only [address, Nat.add_zero]
  have lo : 94263 ≤ address 766 id := by rw [eq, start]; omega
  have hi : address 766 id < 94623 := by rwa [← stop]
  have paid := allMoves (address 766 id) lo hi
  change (moveTest (address 766 id) && decide
    (40061 ≤ target (flat (address 766 id)) ∧ target (flat (address 766 id)) < 40106)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked766Local : Checked (Archive.basis 3 766) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row766.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 766 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal766
    (row766.sound (by decide) tags766 terminal766 replay766) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index766.hits (RankThreeLowData.stars 766) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index766.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 766 localChecks id ordered f high


#print axioms checked766Local

end Levine.RankThreeLowCharts.Chart766
