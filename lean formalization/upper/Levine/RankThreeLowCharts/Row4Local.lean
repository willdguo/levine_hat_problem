import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart4SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart4SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart4SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart4SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart4SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart4SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart4SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart4SharedShards.PricesGroup007
import Levine.RankThreeLowCharts.Chart4SharedShards.PricesGroup008
import Levine.RankThreeLowCharts.Chart4SharedShards.PricesGroup009
import Levine.RankThreeLowCharts.Chart4SharedShards.PricesGroup010
import Levine.RankThreeLowCharts.Chart4SharedShards.PricesGroup011
import Levine.RankThreeLowCharts.Chart4SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart4SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Chart4SharedShards.MovesGroup002
import Levine.RankThreeLowCharts.Chart4SharedShards.MovesGroup003
import Levine.RankThreeLowCharts.Chart4SharedShards.MovesGroup004
import Levine.RankThreeLowCharts.Replay0004

namespace Levine.RankThreeLowCharts.Chart4
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 4 0 = 8347 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 4 = 9564 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 414 816 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange4 pricesRange5) (SpaceCensus.CensusTable.join pricesRange6 pricesRange7))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange8 pricesRange9) (SpaceCensus.CensusTable.join pricesRange10 pricesRange11)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange12 pricesRange13) (SpaceCensus.CensusTable.join pricesRange14 (SpaceCensus.CensusTable.join pricesRange15 pricesRange16))))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange17 pricesRange18) (SpaceCensus.CensusTable.join pricesRange19 pricesRange20)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange21 pricesRange22) (SpaceCensus.CensusTable.join pricesRange23 pricesRange24))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange25 pricesRange26) (SpaceCensus.CensusTable.join pricesRange27 pricesRange28)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange29 pricesRange30) (SpaceCensus.CensusTable.join pricesRange31 (SpaceCensus.CensusTable.join pricesRange32 pricesRange33))))))

private theorem allMoves : Holds moveAndRange 8347 9564 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 (SpaceCensus.CensusTable.join movesRange3 movesRange4))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange5 movesRange6) (SpaceCensus.CensusTable.join movesRange7 (SpaceCensus.CensusTable.join movesRange8 movesRange9)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange10 movesRange11) (SpaceCensus.CensusTable.join movesRange12 (SpaceCensus.CensusTable.join movesRange13 movesRange14))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange15 movesRange16) (SpaceCensus.CensusTable.join movesRange17 (SpaceCensus.CensusTable.join movesRange18 movesRange19)))))

private theorem localChecks (id : ℕ) (_ : address 4 id < 116067)
    (h : address 4 id < RankThreeLowData.upper 4) :
    moveTest (address 4 id) = true ∧
      let t := target (flat (address 4 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 4 id = address 4 0 + id := by simp only [address, Nat.add_zero]
  have lo : 8347 ≤ address 4 id := by rw [eq, start]; omega
  have hi : address 4 id < 9564 := by rwa [← stop]
  have paid := allMoves (address 4 id) lo hi
  change (moveTest (address 4 id) && decide
    (414 ≤ target (flat (address 4 id)) ∧ target (flat (address 4 id)) < 816)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked4Local : Checked (Archive.basis 3 4) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row4.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 4 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal4
    (row4.sound (by decide) tags4 terminal4 replay4) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index4.hits (RankThreeLowData.stars 4) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index4.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 4 localChecks id ordered f high


#print axioms checked4Local

end Levine.RankThreeLowCharts.Chart4
