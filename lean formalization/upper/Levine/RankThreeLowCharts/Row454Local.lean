import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart454SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart454SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart454SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart454SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart454SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart454SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart454SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart454SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart454SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart454SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart454SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart454SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart454SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart454SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart454SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart454SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart454SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart454SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart454SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart454SharedShards.Moves005
import Levine.RankThreeLowCharts.Replay0454

namespace Levine.RankThreeLowCharts.Chart454
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 454 0 = 73677 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 454 = 74013 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 27457 27625 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange3 pricesRange4) (SpaceCensus.CensusTable.join pricesRange5 pricesRange6))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange7 (SpaceCensus.CensusTable.join pricesRange8 pricesRange9)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange10 pricesRange11) (SpaceCensus.CensusTable.join pricesRange12 pricesRange13))))

private theorem allMoves : Holds moveAndRange 73677 74013 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join movesRange3 (SpaceCensus.CensusTable.join movesRange4 movesRange5)))

private theorem localChecks (id : ℕ) (_ : address 454 id < 116067)
    (h : address 454 id < RankThreeLowData.upper 454) :
    moveTest (address 454 id) = true ∧
      let t := target (flat (address 454 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 454 id = address 454 0 + id := by simp only [address, Nat.add_zero]
  have lo : 73677 ≤ address 454 id := by rw [eq, start]; omega
  have hi : address 454 id < 74013 := by rwa [← stop]
  have paid := allMoves (address 454 id) lo hi
  change (moveTest (address 454 id) && decide
    (27457 ≤ target (flat (address 454 id)) ∧ target (flat (address 454 id)) < 27625)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked454Local : Checked (Archive.basis 3 454) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row454.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 454 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal454
    (row454.sound (by decide) tags454 terminal454 replay454) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index454.hits (RankThreeLowData.stars 454) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index454.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 454 localChecks id ordered f high


#print axioms checked454Local

end Levine.RankThreeLowCharts.Chart454
