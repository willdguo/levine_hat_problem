import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart1033SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1033SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1033SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1033SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1033SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1033SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1033SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1033SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart1033SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart1033SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart1033SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart1033SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart1033SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart1033SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart1033SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart1033SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart1033SharedShards.Moves009
import Levine.RankThreeLowCharts.Replay1033

namespace Levine.RankThreeLowCharts.Chart1033
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 1033 0 = 104839 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1033 = 105447 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 45172 45251 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange3 pricesRange4) (SpaceCensus.CensusTable.join pricesRange5 pricesRange6)))

private theorem allMoves : Holds moveAndRange 104839 105447 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 (SpaceCensus.CensusTable.join movesRange3 movesRange4))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange5 movesRange6) (SpaceCensus.CensusTable.join movesRange7 (SpaceCensus.CensusTable.join movesRange8 movesRange9))))

private theorem localChecks (id : ℕ) (_ : address 1033 id < 116067)
    (h : address 1033 id < RankThreeLowData.upper 1033) :
    moveTest (address 1033 id) = true ∧
      let t := target (flat (address 1033 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 1033 id = address 1033 0 + id := by simp only [address, Nat.add_zero]
  have lo : 104839 ≤ address 1033 id := by rw [eq, start]; omega
  have hi : address 1033 id < 105447 := by rwa [← stop]
  have paid := allMoves (address 1033 id) lo hi
  change (moveTest (address 1033 id) && decide
    (45172 ≤ target (flat (address 1033 id)) ∧ target (flat (address 1033 id)) < 45251)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked1033Local : Checked (Archive.basis 3 1033) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1033.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1033 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1033
    (row1033.sound (by decide) tags1033 terminal1033 replay1033) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1033.hits (RankThreeLowData.stars 1033) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1033.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 1033 localChecks id ordered f high


#print axioms checked1033Local

end Levine.RankThreeLowCharts.Chart1033
