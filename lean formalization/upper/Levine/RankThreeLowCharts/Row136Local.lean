import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart136SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart136SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart136SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart136SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart136SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart136SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart136SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart136SharedShards.PricesGroup007
import Levine.RankThreeLowCharts.Chart136SharedShards.PricesGroup008
import Levine.RankThreeLowCharts.Chart136SharedShards.PricesGroup009
import Levine.RankThreeLowCharts.Chart136SharedShards.PricesGroup010
import Levine.RankThreeLowCharts.Chart136SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart136SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Chart136SharedShards.MovesGroup002
import Levine.RankThreeLowCharts.Replay0136

namespace Levine.RankThreeLowCharts.Chart136
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 136 0 = 38252 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 136 = 38798 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 11531 11897 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange3 pricesRange4) (SpaceCensus.CensusTable.join pricesRange5 pricesRange6))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange7 pricesRange8) (SpaceCensus.CensusTable.join pricesRange9 pricesRange10)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange11 pricesRange12) (SpaceCensus.CensusTable.join pricesRange13 pricesRange14)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange15 pricesRange16) (SpaceCensus.CensusTable.join pricesRange17 pricesRange18)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange19 pricesRange20) (SpaceCensus.CensusTable.join pricesRange21 pricesRange22))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange23 pricesRange24) (SpaceCensus.CensusTable.join pricesRange25 pricesRange26)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange27 pricesRange28) (SpaceCensus.CensusTable.join pricesRange29 pricesRange30)))))

private theorem allMoves : Holds moveAndRange 38252 38798 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 movesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange4 movesRange5) (SpaceCensus.CensusTable.join movesRange6 (SpaceCensus.CensusTable.join movesRange7 movesRange8))))

private theorem localChecks (id : ℕ) (_ : address 136 id < 116067)
    (h : address 136 id < RankThreeLowData.upper 136) :
    moveTest (address 136 id) = true ∧
      let t := target (flat (address 136 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 136 id = address 136 0 + id := by simp only [address, Nat.add_zero]
  have lo : 38252 ≤ address 136 id := by rw [eq, start]; omega
  have hi : address 136 id < 38798 := by rwa [← stop]
  have paid := allMoves (address 136 id) lo hi
  change (moveTest (address 136 id) && decide
    (11531 ≤ target (flat (address 136 id)) ∧ target (flat (address 136 id)) < 11897)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked136Local : Checked (Archive.basis 3 136) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row136.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 136 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal136
    (row136.sound (by decide) tags136 terminal136 replay136) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index136.hits (RankThreeLowData.stars 136) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index136.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 136 localChecks id ordered f high


#print axioms checked136Local

end Levine.RankThreeLowCharts.Chart136
