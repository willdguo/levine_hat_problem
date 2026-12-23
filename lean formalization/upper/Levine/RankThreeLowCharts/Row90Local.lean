import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart90SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart90SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart90SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart90SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart90SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart90SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart90SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart90SharedShards.PricesGroup007
import Levine.RankThreeLowCharts.Chart90SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart90SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Chart90SharedShards.MovesGroup002
import Levine.RankThreeLowCharts.Replay0090

namespace Levine.RankThreeLowCharts.Chart90
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 90 0 = 31727 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 90 = 32271 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 9890 10162 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 (SpaceCensus.CensusTable.join pricesRange3 pricesRange4))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange5 (SpaceCensus.CensusTable.join pricesRange6 pricesRange7)) (SpaceCensus.CensusTable.join pricesRange8 (SpaceCensus.CensusTable.join pricesRange9 pricesRange10)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange11 (SpaceCensus.CensusTable.join pricesRange12 pricesRange13)) (SpaceCensus.CensusTable.join pricesRange14 (SpaceCensus.CensusTable.join pricesRange15 pricesRange16))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange17 (SpaceCensus.CensusTable.join pricesRange18 pricesRange19)) (SpaceCensus.CensusTable.join pricesRange20 (SpaceCensus.CensusTable.join pricesRange21 pricesRange22)))))

private theorem allMoves : Holds moveAndRange 31727 32271 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 movesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange4 movesRange5) (SpaceCensus.CensusTable.join movesRange6 (SpaceCensus.CensusTable.join movesRange7 movesRange8))))

private theorem localChecks (id : ℕ) (_ : address 90 id < 116067)
    (h : address 90 id < RankThreeLowData.upper 90) :
    moveTest (address 90 id) = true ∧
      let t := target (flat (address 90 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 90 id = address 90 0 + id := by simp only [address, Nat.add_zero]
  have lo : 31727 ≤ address 90 id := by rw [eq, start]; omega
  have hi : address 90 id < 32271 := by rwa [← stop]
  have paid := allMoves (address 90 id) lo hi
  change (moveTest (address 90 id) && decide
    (9890 ≤ target (flat (address 90 id)) ∧ target (flat (address 90 id)) < 10162)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked90Local : Checked (Archive.basis 3 90) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row90.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 90 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal90
    (row90.sound (by decide) tags90 terminal90 replay90) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index90.hits (RankThreeLowData.stars 90) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index90.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 90 localChecks id ordered f high


#print axioms checked90Local

end Levine.RankThreeLowCharts.Chart90
