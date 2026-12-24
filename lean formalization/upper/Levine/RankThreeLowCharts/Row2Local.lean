import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart2SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart2SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart2SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart2SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart2SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart2SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart2SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart2SharedShards.PricesGroup007
import Levine.RankThreeLowCharts.Chart2SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart2SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Chart2SharedShards.MovesGroup002
import Levine.RankThreeLowCharts.Chart2SharedShards.MovesGroup003
import Levine.RankThreeLowCharts.Chart2SharedShards.MovesGroup004
import Levine.RankThreeLowCharts.Chart2SharedShards.MovesGroup005
import Levine.RankThreeLowCharts.Chart2SharedShards.MovesGroup006
import Levine.RankThreeLowCharts.Chart2SharedShards.MovesGroup007
import Levine.RankThreeLowCharts.Replay0002

namespace Levine.RankThreeLowCharts.Chart2
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 2 0 = 6485 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 2 = 8347 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 126 414 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join pricesRange3 (SpaceCensus.CensusTable.join pricesRange4 pricesRange5))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8)) (SpaceCensus.CensusTable.join pricesRange9 (SpaceCensus.CensusTable.join pricesRange10 pricesRange11)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange12 (SpaceCensus.CensusTable.join pricesRange13 pricesRange14)) (SpaceCensus.CensusTable.join pricesRange15 (SpaceCensus.CensusTable.join pricesRange16 pricesRange17))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange18 (SpaceCensus.CensusTable.join pricesRange19 pricesRange20)) (SpaceCensus.CensusTable.join pricesRange21 (SpaceCensus.CensusTable.join pricesRange22 pricesRange23)))))

private theorem allMoves : Holds moveAndRange 6485 8347 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange3 movesRange4) (SpaceCensus.CensusTable.join movesRange5 movesRange6))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange7 movesRange8) (SpaceCensus.CensusTable.join movesRange9 movesRange10)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange11 movesRange12) (SpaceCensus.CensusTable.join movesRange13 movesRange14)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange15 (SpaceCensus.CensusTable.join movesRange16 movesRange17)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange18 movesRange19) (SpaceCensus.CensusTable.join movesRange20 movesRange21))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange22 movesRange23) (SpaceCensus.CensusTable.join movesRange24 movesRange25)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange26 movesRange27) (SpaceCensus.CensusTable.join movesRange28 movesRange29)))))

private theorem localChecks (id : ℕ) (_ : address 2 id < 116067)
    (h : address 2 id < RankThreeLowData.upper 2) :
    moveTest (address 2 id) = true ∧
      let t := target (flat (address 2 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 2 id = address 2 0 + id := by simp only [address, Nat.add_zero]
  have lo : 6485 ≤ address 2 id := by rw [eq, start]; omega
  have hi : address 2 id < 8347 := by rwa [← stop]
  have paid := allMoves (address 2 id) lo hi
  change (moveTest (address 2 id) && decide
    (126 ≤ target (flat (address 2 id)) ∧ target (flat (address 2 id)) < 414)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked2Local : Checked (Archive.basis 3 2) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row2.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 2 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal2
    (row2.sound (by decide) tags2 terminal2 replay2) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index2.hits (RankThreeLowData.stars 2) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index2.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 2 localChecks id ordered f high


#print axioms checked2Local

end Levine.RankThreeLowCharts.Chart2
