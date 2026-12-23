import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart44SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart44SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart44SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart44SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart44SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart44SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart44SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart44SharedShards.PricesGroup007
import Levine.RankThreeLowCharts.Chart44SharedShards.PricesGroup008
import Levine.RankThreeLowCharts.Chart44SharedShards.PricesGroup009
import Levine.RankThreeLowCharts.Chart44SharedShards.PricesGroup010
import Levine.RankThreeLowCharts.Chart44SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart44SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Chart44SharedShards.MovesGroup002
import Levine.RankThreeLowCharts.Replay0044

namespace Levine.RankThreeLowCharts.Chart44
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 44 0 = 19083 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 44 = 19812 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 3274 3644 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange3 pricesRange4) (SpaceCensus.CensusTable.join pricesRange5 pricesRange6))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange7 pricesRange8) (SpaceCensus.CensusTable.join pricesRange9 pricesRange10)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange11 pricesRange12) (SpaceCensus.CensusTable.join pricesRange13 pricesRange14)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange15 pricesRange16) (SpaceCensus.CensusTable.join pricesRange17 pricesRange18)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange19 pricesRange20) (SpaceCensus.CensusTable.join pricesRange21 pricesRange22))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange23 pricesRange24) (SpaceCensus.CensusTable.join pricesRange25 pricesRange26)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange27 pricesRange28) (SpaceCensus.CensusTable.join pricesRange29 pricesRange30)))))

private theorem allMoves : Holds moveAndRange 19083 19812 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join movesRange3 (SpaceCensus.CensusTable.join movesRange4 movesRange5))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange6 (SpaceCensus.CensusTable.join movesRange7 movesRange8)) (SpaceCensus.CensusTable.join movesRange9 (SpaceCensus.CensusTable.join movesRange10 movesRange11))))

private theorem localChecks (id : ℕ) (_ : address 44 id < 116067)
    (h : address 44 id < RankThreeLowData.upper 44) :
    moveTest (address 44 id) = true ∧
      let t := target (flat (address 44 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 44 id = address 44 0 + id := by simp only [address, Nat.add_zero]
  have lo : 19083 ≤ address 44 id := by rw [eq, start]; omega
  have hi : address 44 id < 19812 := by rwa [← stop]
  have paid := allMoves (address 44 id) lo hi
  change (moveTest (address 44 id) && decide
    (3274 ≤ target (flat (address 44 id)) ∧ target (flat (address 44 id)) < 3644)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked44Local : Checked (Archive.basis 3 44) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row44.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 44 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal44
    (row44.sound (by decide) tags44 terminal44 replay44) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index44.hits (RankThreeLowData.stars 44) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index44.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 44 localChecks id ordered f high


#print axioms checked44Local

end Levine.RankThreeLowCharts.Chart44
