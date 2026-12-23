import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart53SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart53SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart53SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart53SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart53SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart53SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart53SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart53SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart53SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Chart53SharedShards.MovesGroup002
import Levine.RankThreeLowCharts.Chart53SharedShards.MovesGroup003
import Levine.RankThreeLowCharts.Chart53SharedShards.MovesGroup004
import Levine.RankThreeLowCharts.Replay0053

namespace Levine.RankThreeLowCharts.Chart53
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 53 0 = 21643 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 53 = 22808 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 4298 4549 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 (SpaceCensus.CensusTable.join pricesRange3 pricesRange4))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange5 pricesRange6) (SpaceCensus.CensusTable.join pricesRange7 (SpaceCensus.CensusTable.join pricesRange8 pricesRange9)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange10 pricesRange11) (SpaceCensus.CensusTable.join pricesRange12 (SpaceCensus.CensusTable.join pricesRange13 pricesRange14))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange15 (SpaceCensus.CensusTable.join pricesRange16 pricesRange17)) (SpaceCensus.CensusTable.join pricesRange18 (SpaceCensus.CensusTable.join pricesRange19 pricesRange20)))))

private theorem allMoves : Holds moveAndRange 21643 22808 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 movesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange4 movesRange5) (SpaceCensus.CensusTable.join movesRange6 (SpaceCensus.CensusTable.join movesRange7 movesRange8)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange9 movesRange10) (SpaceCensus.CensusTable.join movesRange11 (SpaceCensus.CensusTable.join movesRange12 movesRange13))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange14 movesRange15) (SpaceCensus.CensusTable.join movesRange16 (SpaceCensus.CensusTable.join movesRange17 movesRange18)))))

private theorem localChecks (id : ℕ) (_ : address 53 id < 116067)
    (h : address 53 id < RankThreeLowData.upper 53) :
    moveTest (address 53 id) = true ∧
      let t := target (flat (address 53 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 53 id = address 53 0 + id := by simp only [address, Nat.add_zero]
  have lo : 21643 ≤ address 53 id := by rw [eq, start]; omega
  have hi : address 53 id < 22808 := by rwa [← stop]
  have paid := allMoves (address 53 id) lo hi
  change (moveTest (address 53 id) && decide
    (4298 ≤ target (flat (address 53 id)) ∧ target (flat (address 53 id)) < 4549)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked53Local : Checked (Archive.basis 3 53) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row53.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 53 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal53
    (row53.sound (by decide) tags53 terminal53 replay53) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index53.hits (RankThreeLowData.stars 53) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index53.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 53 localChecks id ordered f high


#print axioms checked53Local

end Levine.RankThreeLowCharts.Chart53
