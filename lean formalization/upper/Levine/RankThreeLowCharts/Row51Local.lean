import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart51SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart51SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart51SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart51SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart51SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart51SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart51SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart51SharedShards.PricesGroup007
import Levine.RankThreeLowCharts.Chart51SharedShards.PricesGroup008
import Levine.RankThreeLowCharts.Chart51SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart51SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Chart51SharedShards.MovesGroup002
import Levine.RankThreeLowCharts.Chart51SharedShards.MovesGroup003
import Levine.RankThreeLowCharts.Chart51SharedShards.MovesGroup004
import Levine.RankThreeLowCharts.Replay0051

namespace Levine.RankThreeLowCharts.Chart51
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 51 0 = 20304 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 51 = 21470 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 3924 4233 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join pricesRange3 (SpaceCensus.CensusTable.join pricesRange4 pricesRange5))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange9 pricesRange10) (SpaceCensus.CensusTable.join pricesRange11 pricesRange12)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange13 (SpaceCensus.CensusTable.join pricesRange14 pricesRange15)) (SpaceCensus.CensusTable.join pricesRange16 (SpaceCensus.CensusTable.join pricesRange17 pricesRange18))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange19 (SpaceCensus.CensusTable.join pricesRange20 pricesRange21)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange22 pricesRange23) (SpaceCensus.CensusTable.join pricesRange24 pricesRange25)))))

private theorem allMoves : Holds moveAndRange 20304 21470 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 movesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange4 movesRange5) (SpaceCensus.CensusTable.join movesRange6 (SpaceCensus.CensusTable.join movesRange7 movesRange8)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange9 movesRange10) (SpaceCensus.CensusTable.join movesRange11 (SpaceCensus.CensusTable.join movesRange12 movesRange13))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange14 movesRange15) (SpaceCensus.CensusTable.join movesRange16 (SpaceCensus.CensusTable.join movesRange17 movesRange18)))))

private theorem localChecks (id : ℕ) (_ : address 51 id < 116067)
    (h : address 51 id < RankThreeLowData.upper 51) :
    moveTest (address 51 id) = true ∧
      let t := target (flat (address 51 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 51 id = address 51 0 + id := by simp only [address, Nat.add_zero]
  have lo : 20304 ≤ address 51 id := by rw [eq, start]; omega
  have hi : address 51 id < 21470 := by rwa [← stop]
  have paid := allMoves (address 51 id) lo hi
  change (moveTest (address 51 id) && decide
    (3924 ≤ target (flat (address 51 id)) ∧ target (flat (address 51 id)) < 4233)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked51Local : Checked (Archive.basis 3 51) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row51.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 51 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal51
    (row51.sound (by decide) tags51 terminal51 replay51) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index51.hits (RankThreeLowData.stars 51) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index51.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 51 localChecks id ordered f high


#print axioms checked51Local

end Levine.RankThreeLowCharts.Chart51
