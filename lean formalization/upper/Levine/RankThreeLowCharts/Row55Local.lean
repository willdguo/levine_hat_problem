import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart55SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart55SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart55SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart55SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart55SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart55SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart55SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart55SharedShards.PricesGroup007
import Levine.RankThreeLowCharts.Chart55SharedShards.PricesGroup008
import Levine.RankThreeLowCharts.Chart55SharedShards.PricesGroup009
import Levine.RankThreeLowCharts.Chart55SharedShards.PricesGroup010
import Levine.RankThreeLowCharts.Chart55SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart55SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Chart55SharedShards.MovesGroup002
import Levine.RankThreeLowCharts.Chart55SharedShards.MovesGroup003
import Levine.RankThreeLowCharts.Chart55SharedShards.MovesGroup004
import Levine.RankThreeLowCharts.Replay0055

namespace Levine.RankThreeLowCharts.Chart55
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 55 0 = 23967 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 55 = 25133 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 4930 5302 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange3 pricesRange4) (SpaceCensus.CensusTable.join pricesRange5 pricesRange6))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange7 pricesRange8) (SpaceCensus.CensusTable.join pricesRange9 pricesRange10)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange11 pricesRange12) (SpaceCensus.CensusTable.join pricesRange13 pricesRange14)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange15 pricesRange16) (SpaceCensus.CensusTable.join pricesRange17 pricesRange18)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange19 pricesRange20) (SpaceCensus.CensusTable.join pricesRange21 pricesRange22))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange23 pricesRange24) (SpaceCensus.CensusTable.join pricesRange25 pricesRange26)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange27 pricesRange28) (SpaceCensus.CensusTable.join pricesRange29 pricesRange30)))))

private theorem allMoves : Holds moveAndRange 23967 25133 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 movesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange4 movesRange5) (SpaceCensus.CensusTable.join movesRange6 (SpaceCensus.CensusTable.join movesRange7 movesRange8)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange9 movesRange10) (SpaceCensus.CensusTable.join movesRange11 (SpaceCensus.CensusTable.join movesRange12 movesRange13))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange14 movesRange15) (SpaceCensus.CensusTable.join movesRange16 (SpaceCensus.CensusTable.join movesRange17 movesRange18)))))

private theorem localChecks (id : ℕ) (_ : address 55 id < 116067)
    (h : address 55 id < RankThreeLowData.upper 55) :
    moveTest (address 55 id) = true ∧
      let t := target (flat (address 55 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 55 id = address 55 0 + id := by simp only [address, Nat.add_zero]
  have lo : 23967 ≤ address 55 id := by rw [eq, start]; omega
  have hi : address 55 id < 25133 := by rwa [← stop]
  have paid := allMoves (address 55 id) lo hi
  change (moveTest (address 55 id) && decide
    (4930 ≤ target (flat (address 55 id)) ∧ target (flat (address 55 id)) < 5302)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked55Local : Checked (Archive.basis 3 55) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row55.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 55 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal55
    (row55.sound (by decide) tags55 terminal55 replay55) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index55.hits (RankThreeLowData.stars 55) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index55.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 55 localChecks id ordered f high


#print axioms checked55Local

end Levine.RankThreeLowCharts.Chart55
