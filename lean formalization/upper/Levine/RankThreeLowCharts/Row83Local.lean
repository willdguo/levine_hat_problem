import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart83SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart83SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart83SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart83SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart83SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart83SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart83SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart83SharedShards.PricesGroup007
import Levine.RankThreeLowCharts.Chart83SharedShards.PricesGroup008
import Levine.RankThreeLowCharts.Chart83SharedShards.PricesGroup009
import Levine.RankThreeLowCharts.Chart83SharedShards.PricesGroup010
import Levine.RankThreeLowCharts.Chart83SharedShards.PricesGroup011
import Levine.RankThreeLowCharts.Chart83SharedShards.PricesGroup012
import Levine.RankThreeLowCharts.Chart83SharedShards.PricesGroup013
import Levine.RankThreeLowCharts.Chart83SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart83SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Chart83SharedShards.MovesGroup002
import Levine.RankThreeLowCharts.Replay0083

namespace Levine.RankThreeLowCharts.Chart83
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 83 0 = 29549 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 83 = 30283 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 8487 8957 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 (SpaceCensus.CensusTable.join pricesRange3 pricesRange4))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange5 pricesRange6) (SpaceCensus.CensusTable.join pricesRange7 (SpaceCensus.CensusTable.join pricesRange8 pricesRange9)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange10 pricesRange11) (SpaceCensus.CensusTable.join pricesRange12 (SpaceCensus.CensusTable.join pricesRange13 pricesRange14))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange15 pricesRange16) (SpaceCensus.CensusTable.join pricesRange17 (SpaceCensus.CensusTable.join pricesRange18 pricesRange19))))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange20 pricesRange21) (SpaceCensus.CensusTable.join pricesRange22 (SpaceCensus.CensusTable.join pricesRange23 pricesRange24))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange25 pricesRange26) (SpaceCensus.CensusTable.join pricesRange27 (SpaceCensus.CensusTable.join pricesRange28 pricesRange29)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange30 pricesRange31) (SpaceCensus.CensusTable.join pricesRange32 (SpaceCensus.CensusTable.join pricesRange33 pricesRange34))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange35 pricesRange36) (SpaceCensus.CensusTable.join pricesRange37 (SpaceCensus.CensusTable.join pricesRange38 pricesRange39))))))

private theorem allMoves : Holds moveAndRange 29549 30283 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join movesRange3 (SpaceCensus.CensusTable.join movesRange4 movesRange5))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange6 (SpaceCensus.CensusTable.join movesRange7 movesRange8)) (SpaceCensus.CensusTable.join movesRange9 (SpaceCensus.CensusTable.join movesRange10 movesRange11))))

private theorem localChecks (id : ℕ) (_ : address 83 id < 116067)
    (h : address 83 id < RankThreeLowData.upper 83) :
    moveTest (address 83 id) = true ∧
      let t := target (flat (address 83 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 83 id = address 83 0 + id := by simp only [address, Nat.add_zero]
  have lo : 29549 ≤ address 83 id := by rw [eq, start]; omega
  have hi : address 83 id < 30283 := by rwa [← stop]
  have paid := allMoves (address 83 id) lo hi
  change (moveTest (address 83 id) && decide
    (8487 ≤ target (flat (address 83 id)) ∧ target (flat (address 83 id)) < 8957)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked83Local : Checked (Archive.basis 3 83) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row83.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 83 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal83
    (row83.sound (by decide) tags83 terminal83 replay83) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index83.hits (RankThreeLowData.stars 83) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index83.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 83 localChecks id ordered f high


#print axioms checked83Local

end Levine.RankThreeLowCharts.Chart83
