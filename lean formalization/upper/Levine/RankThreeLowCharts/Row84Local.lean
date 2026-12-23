import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart84SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart84SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart84SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart84SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart84SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart84SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart84SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart84SharedShards.PricesGroup007
import Levine.RankThreeLowCharts.Chart84SharedShards.PricesGroup008
import Levine.RankThreeLowCharts.Chart84SharedShards.PricesGroup009
import Levine.RankThreeLowCharts.Chart84SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart84SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Chart84SharedShards.MovesGroup002
import Levine.RankThreeLowCharts.Replay0084

namespace Levine.RankThreeLowCharts.Chart84
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 84 0 = 30283 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 84 = 30847 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 8957 9302 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange3 pricesRange4) (SpaceCensus.CensusTable.join pricesRange5 pricesRange6))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange7 (SpaceCensus.CensusTable.join pricesRange8 pricesRange9)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange10 pricesRange11) (SpaceCensus.CensusTable.join pricesRange12 pricesRange13)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange14 (SpaceCensus.CensusTable.join pricesRange15 pricesRange16)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange17 pricesRange18) (SpaceCensus.CensusTable.join pricesRange19 pricesRange20))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange21 pricesRange22) (SpaceCensus.CensusTable.join pricesRange23 pricesRange24)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange25 pricesRange26) (SpaceCensus.CensusTable.join pricesRange27 pricesRange28)))))

private theorem allMoves : Holds moveAndRange 30283 30847 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 movesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange4 movesRange5) (SpaceCensus.CensusTable.join movesRange6 (SpaceCensus.CensusTable.join movesRange7 movesRange8))))

private theorem localChecks (id : ℕ) (_ : address 84 id < 116067)
    (h : address 84 id < RankThreeLowData.upper 84) :
    moveTest (address 84 id) = true ∧
      let t := target (flat (address 84 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 84 id = address 84 0 + id := by simp only [address, Nat.add_zero]
  have lo : 30283 ≤ address 84 id := by rw [eq, start]; omega
  have hi : address 84 id < 30847 := by rwa [← stop]
  have paid := allMoves (address 84 id) lo hi
  change (moveTest (address 84 id) && decide
    (8957 ≤ target (flat (address 84 id)) ∧ target (flat (address 84 id)) < 9302)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked84Local : Checked (Archive.basis 3 84) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row84.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 84 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal84
    (row84.sound (by decide) tags84 terminal84 replay84) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index84.hits (RankThreeLowData.stars 84) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index84.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 84 localChecks id ordered f high


#print axioms checked84Local

end Levine.RankThreeLowCharts.Chart84
