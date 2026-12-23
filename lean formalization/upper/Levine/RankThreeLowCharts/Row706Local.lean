import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart706SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart706SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart706SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart706SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart706SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart706SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart706SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart706SharedShards.PricesGroup007
import Levine.RankThreeLowCharts.Chart706SharedShards.PricesGroup008
import Levine.RankThreeLowCharts.Chart706SharedShards.PricesGroup009
import Levine.RankThreeLowCharts.Chart706SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart706SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Replay0706

namespace Levine.RankThreeLowCharts.Chart706
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 706 0 = 91121 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 706 = 91536 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 37761 38089 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange3 pricesRange4) (SpaceCensus.CensusTable.join pricesRange5 pricesRange6))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange7 (SpaceCensus.CensusTable.join pricesRange8 pricesRange9)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange10 pricesRange11) (SpaceCensus.CensusTable.join pricesRange12 pricesRange13)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange14 (SpaceCensus.CensusTable.join pricesRange15 pricesRange16)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange17 pricesRange18) (SpaceCensus.CensusTable.join pricesRange19 pricesRange20))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange21 (SpaceCensus.CensusTable.join pricesRange22 pricesRange23)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange24 pricesRange25) (SpaceCensus.CensusTable.join pricesRange26 pricesRange27)))))

private theorem allMoves : Holds moveAndRange 91121 91536 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange3 movesRange4) (SpaceCensus.CensusTable.join movesRange5 movesRange6)))

private theorem localChecks (id : ℕ) (_ : address 706 id < 116067)
    (h : address 706 id < RankThreeLowData.upper 706) :
    moveTest (address 706 id) = true ∧
      let t := target (flat (address 706 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 706 id = address 706 0 + id := by simp only [address, Nat.add_zero]
  have lo : 91121 ≤ address 706 id := by rw [eq, start]; omega
  have hi : address 706 id < 91536 := by rwa [← stop]
  have paid := allMoves (address 706 id) lo hi
  change (moveTest (address 706 id) && decide
    (37761 ≤ target (flat (address 706 id)) ∧ target (flat (address 706 id)) < 38089)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked706Local : Checked (Archive.basis 3 706) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row706.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 706 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal706
    (row706.sound (by decide) tags706 terminal706 replay706) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index706.hits (RankThreeLowData.stars 706) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index706.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 706 localChecks id ordered f high


#print axioms checked706Local

end Levine.RankThreeLowCharts.Chart706
