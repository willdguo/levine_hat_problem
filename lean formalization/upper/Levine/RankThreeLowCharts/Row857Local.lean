import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart857SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart857SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart857SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart857SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart857SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart857SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart857SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart857SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart857SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart857SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart857SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart857SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart857SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart857SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart857SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart857SharedShards.Moves002
import Levine.RankThreeLowCharts.Replay0857

namespace Levine.RankThreeLowCharts.Chart857
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 857 0 = 99531 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 857 = 99683 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 42392 42544 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join pricesRange3 (SpaceCensus.CensusTable.join pricesRange4 pricesRange5))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange9 pricesRange10) (SpaceCensus.CensusTable.join pricesRange11 pricesRange12))))

private theorem allMoves : Holds moveAndRange 99531 99683 :=
  (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2))

private theorem localChecks (id : ℕ) (_ : address 857 id < 116067)
    (h : address 857 id < RankThreeLowData.upper 857) :
    moveTest (address 857 id) = true ∧
      let t := target (flat (address 857 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 857 id = address 857 0 + id := by simp only [address, Nat.add_zero]
  have lo : 99531 ≤ address 857 id := by rw [eq, start]; omega
  have hi : address 857 id < 99683 := by rwa [← stop]
  have paid := allMoves (address 857 id) lo hi
  change (moveTest (address 857 id) && decide
    (42392 ≤ target (flat (address 857 id)) ∧ target (flat (address 857 id)) < 42544)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked857Local : Checked (Archive.basis 3 857) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row857.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 857 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal857
    (row857.sound (by decide) tags857 terminal857 replay857) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index857.hits (RankThreeLowData.stars 857) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index857.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 857 localChecks id ordered f high


#print axioms checked857Local

end Levine.RankThreeLowCharts.Chart857
