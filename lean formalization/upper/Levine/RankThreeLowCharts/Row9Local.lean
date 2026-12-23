import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart9SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart9SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart9SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart9SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart9SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart9SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart9SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart9SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart9SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Chart9SharedShards.MovesGroup002
import Levine.RankThreeLowCharts.Chart9SharedShards.MovesGroup003
import Levine.RankThreeLowCharts.Chart9SharedShards.MovesGroup004
import Levine.RankThreeLowCharts.Replay0009

namespace Levine.RankThreeLowCharts.Chart9
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 9 0 = 11540 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 9 = 12811 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 1636 1860 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange4 pricesRange5) (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange9 pricesRange10) (SpaceCensus.CensusTable.join pricesRange11 (SpaceCensus.CensusTable.join pricesRange12 pricesRange13))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange14 pricesRange15) (SpaceCensus.CensusTable.join pricesRange16 (SpaceCensus.CensusTable.join pricesRange17 pricesRange18)))))

private theorem allMoves : Holds moveAndRange 11540 12811 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 (SpaceCensus.CensusTable.join movesRange3 movesRange4))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange5 movesRange6) (SpaceCensus.CensusTable.join movesRange7 (SpaceCensus.CensusTable.join movesRange8 movesRange9)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange10 movesRange11) (SpaceCensus.CensusTable.join movesRange12 (SpaceCensus.CensusTable.join movesRange13 movesRange14))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange15 movesRange16) (SpaceCensus.CensusTable.join movesRange17 (SpaceCensus.CensusTable.join movesRange18 movesRange19)))))

private theorem localChecks (id : ℕ) (_ : address 9 id < 116067)
    (h : address 9 id < RankThreeLowData.upper 9) :
    moveTest (address 9 id) = true ∧
      let t := target (flat (address 9 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 9 id = address 9 0 + id := by simp only [address, Nat.add_zero]
  have lo : 11540 ≤ address 9 id := by rw [eq, start]; omega
  have hi : address 9 id < 12811 := by rwa [← stop]
  have paid := allMoves (address 9 id) lo hi
  change (moveTest (address 9 id) && decide
    (1636 ≤ target (flat (address 9 id)) ∧ target (flat (address 9 id)) < 1860)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked9Local : Checked (Archive.basis 3 9) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row9.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 9 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal9
    (row9.sound (by decide) tags9 terminal9 replay9) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index9.hits (RankThreeLowData.stars 9) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index9.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 9 localChecks id ordered f high


#print axioms checked9Local

end Levine.RankThreeLowCharts.Chart9
