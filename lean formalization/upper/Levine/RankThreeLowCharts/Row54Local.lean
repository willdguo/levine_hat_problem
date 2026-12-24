import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart54SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart54SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart54SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart54SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart54SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart54SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart54SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart54SharedShards.PricesGroup007
import Levine.RankThreeLowCharts.Chart54SharedShards.PricesGroup008
import Levine.RankThreeLowCharts.Chart54SharedShards.PricesGroup009
import Levine.RankThreeLowCharts.Chart54SharedShards.PricesGroup010
import Levine.RankThreeLowCharts.Chart54SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart54SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Chart54SharedShards.MovesGroup002
import Levine.RankThreeLowCharts.Chart54SharedShards.MovesGroup003
import Levine.RankThreeLowCharts.Chart54SharedShards.MovesGroup004
import Levine.RankThreeLowCharts.Replay0054

namespace Levine.RankThreeLowCharts.Chart54
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 54 0 = 22808 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 54 = 23967 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 4549 4930 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange4 pricesRange5) (SpaceCensus.CensusTable.join pricesRange6 pricesRange7))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange8 pricesRange9) (SpaceCensus.CensusTable.join pricesRange10 pricesRange11)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange12 pricesRange13) (SpaceCensus.CensusTable.join pricesRange14 pricesRange15)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange16 pricesRange17) (SpaceCensus.CensusTable.join pricesRange18 pricesRange19)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange20 pricesRange21) (SpaceCensus.CensusTable.join pricesRange22 pricesRange23))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange24 pricesRange25) (SpaceCensus.CensusTable.join pricesRange26 pricesRange27)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange28 pricesRange29) (SpaceCensus.CensusTable.join pricesRange30 pricesRange31)))))

private theorem allMoves : Holds moveAndRange 22808 23967 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 movesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange4 movesRange5) (SpaceCensus.CensusTable.join movesRange6 (SpaceCensus.CensusTable.join movesRange7 movesRange8)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange9 movesRange10) (SpaceCensus.CensusTable.join movesRange11 (SpaceCensus.CensusTable.join movesRange12 movesRange13))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange14 movesRange15) (SpaceCensus.CensusTable.join movesRange16 (SpaceCensus.CensusTable.join movesRange17 movesRange18)))))

private theorem localChecks (id : ℕ) (_ : address 54 id < 116067)
    (h : address 54 id < RankThreeLowData.upper 54) :
    moveTest (address 54 id) = true ∧
      let t := target (flat (address 54 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 54 id = address 54 0 + id := by simp only [address, Nat.add_zero]
  have lo : 22808 ≤ address 54 id := by rw [eq, start]; omega
  have hi : address 54 id < 23967 := by rwa [← stop]
  have paid := allMoves (address 54 id) lo hi
  change (moveTest (address 54 id) && decide
    (4549 ≤ target (flat (address 54 id)) ∧ target (flat (address 54 id)) < 4930)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked54Local : Checked (Archive.basis 3 54) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row54.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 54 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal54
    (row54.sound (by decide) tags54 terminal54 replay54) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index54.hits (RankThreeLowData.stars 54) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index54.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 54 localChecks id ordered f high


#print axioms checked54Local

end Levine.RankThreeLowCharts.Chart54
