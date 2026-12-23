import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart520SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart520SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart520SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart520SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart520SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart520SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart520SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart520SharedShards.PricesGroup007
import Levine.RankThreeLowCharts.Chart520SharedShards.PricesGroup008
import Levine.RankThreeLowCharts.Chart520SharedShards.PricesGroup009
import Levine.RankThreeLowCharts.Chart520SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart520SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Replay0520

namespace Levine.RankThreeLowCharts.Chart520
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 520 0 = 82016 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 520 = 82360 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 31245 31589 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange3 pricesRange4) (SpaceCensus.CensusTable.join pricesRange5 pricesRange6))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange7 (SpaceCensus.CensusTable.join pricesRange8 pricesRange9)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange10 pricesRange11) (SpaceCensus.CensusTable.join pricesRange12 pricesRange13)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange14 (SpaceCensus.CensusTable.join pricesRange15 pricesRange16)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange17 pricesRange18) (SpaceCensus.CensusTable.join pricesRange19 pricesRange20))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange21 pricesRange22) (SpaceCensus.CensusTable.join pricesRange23 pricesRange24)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange25 pricesRange26) (SpaceCensus.CensusTable.join pricesRange27 pricesRange28)))))

private theorem allMoves : Holds moveAndRange 82016 82360 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join movesRange3 (SpaceCensus.CensusTable.join movesRange4 movesRange5)))

private theorem localChecks (id : ℕ) (_ : address 520 id < 116067)
    (h : address 520 id < RankThreeLowData.upper 520) :
    moveTest (address 520 id) = true ∧
      let t := target (flat (address 520 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 520 id = address 520 0 + id := by simp only [address, Nat.add_zero]
  have lo : 82016 ≤ address 520 id := by rw [eq, start]; omega
  have hi : address 520 id < 82360 := by rwa [← stop]
  have paid := allMoves (address 520 id) lo hi
  change (moveTest (address 520 id) && decide
    (31245 ≤ target (flat (address 520 id)) ∧ target (flat (address 520 id)) < 31589)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked520Local : Checked (Archive.basis 3 520) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row520.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 520 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal520
    (row520.sound (by decide) tags520 terminal520 replay520) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index520.hits (RankThreeLowData.stars 520) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index520.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 520 localChecks id ordered f high


#print axioms checked520Local

end Levine.RankThreeLowCharts.Chart520
