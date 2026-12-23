import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart120SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart120SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart120SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart120SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart120SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart120SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart120SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart120SharedShards.PricesGroup007
import Levine.RankThreeLowCharts.Chart120SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart120SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Chart120SharedShards.MovesGroup002
import Levine.RankThreeLowCharts.Replay0120

namespace Levine.RankThreeLowCharts.Chart120
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 120 0 = 37631 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 120 = 38161 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 11200 11465 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 (SpaceCensus.CensusTable.join pricesRange3 pricesRange4))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange5 (SpaceCensus.CensusTable.join pricesRange6 pricesRange7)) (SpaceCensus.CensusTable.join pricesRange8 (SpaceCensus.CensusTable.join pricesRange9 pricesRange10)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange11 (SpaceCensus.CensusTable.join pricesRange12 pricesRange13)) (SpaceCensus.CensusTable.join pricesRange14 (SpaceCensus.CensusTable.join pricesRange15 pricesRange16))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange17 (SpaceCensus.CensusTable.join pricesRange18 pricesRange19)) (SpaceCensus.CensusTable.join pricesRange20 (SpaceCensus.CensusTable.join pricesRange21 pricesRange22)))))

private theorem allMoves : Holds moveAndRange 37631 38161 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 movesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange4 movesRange5) (SpaceCensus.CensusTable.join movesRange6 (SpaceCensus.CensusTable.join movesRange7 movesRange8))))

private theorem localChecks (id : ℕ) (_ : address 120 id < 116067)
    (h : address 120 id < RankThreeLowData.upper 120) :
    moveTest (address 120 id) = true ∧
      let t := target (flat (address 120 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 120 id = address 120 0 + id := by simp only [address, Nat.add_zero]
  have lo : 37631 ≤ address 120 id := by rw [eq, start]; omega
  have hi : address 120 id < 38161 := by rwa [← stop]
  have paid := allMoves (address 120 id) lo hi
  change (moveTest (address 120 id) && decide
    (11200 ≤ target (flat (address 120 id)) ∧ target (flat (address 120 id)) < 11465)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked120Local : Checked (Archive.basis 3 120) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row120.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 120 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal120
    (row120.sound (by decide) tags120 terminal120 replay120) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index120.hits (RankThreeLowData.stars 120) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index120.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 120 localChecks id ordered f high


#print axioms checked120Local

end Levine.RankThreeLowCharts.Chart120
