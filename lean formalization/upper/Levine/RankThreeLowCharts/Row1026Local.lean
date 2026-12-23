import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart1026SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1026SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1026SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1026SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1026SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1026SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart1026SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart1026SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart1026SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart1026SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart1026SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart1026SharedShards.Moves006
import Levine.RankThreeLowCharts.Replay1026

namespace Levine.RankThreeLowCharts.Chart1026
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 1026 0 = 104350 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1026 = 104770 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 45060 45116 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 (SpaceCensus.CensusTable.join pricesRange3 pricesRange4)))

private theorem allMoves : Holds moveAndRange 104350 104770 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange3 movesRange4) (SpaceCensus.CensusTable.join movesRange5 movesRange6)))

private theorem localChecks (id : ℕ) (_ : address 1026 id < 116067)
    (h : address 1026 id < RankThreeLowData.upper 1026) :
    moveTest (address 1026 id) = true ∧
      let t := target (flat (address 1026 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 1026 id = address 1026 0 + id := by simp only [address, Nat.add_zero]
  have lo : 104350 ≤ address 1026 id := by rw [eq, start]; omega
  have hi : address 1026 id < 104770 := by rwa [← stop]
  have paid := allMoves (address 1026 id) lo hi
  change (moveTest (address 1026 id) && decide
    (45060 ≤ target (flat (address 1026 id)) ∧ target (flat (address 1026 id)) < 45116)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked1026Local : Checked (Archive.basis 3 1026) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1026.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1026 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1026
    (row1026.sound (by decide) tags1026 terminal1026 replay1026) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1026.hits (RankThreeLowData.stars 1026) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1026.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 1026 localChecks id ordered f high


#print axioms checked1026Local

end Levine.RankThreeLowCharts.Chart1026
