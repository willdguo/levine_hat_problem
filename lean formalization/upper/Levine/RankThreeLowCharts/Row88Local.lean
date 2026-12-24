import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart88SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart88SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart88SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart88SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart88SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart88SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart88SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart88SharedShards.PricesGroup007
import Levine.RankThreeLowCharts.Chart88SharedShards.PricesGroup008
import Levine.RankThreeLowCharts.Chart88SharedShards.PricesGroup009
import Levine.RankThreeLowCharts.Chart88SharedShards.PricesGroup010
import Levine.RankThreeLowCharts.Chart88SharedShards.PricesGroup011
import Levine.RankThreeLowCharts.Chart88SharedShards.PricesGroup012
import Levine.RankThreeLowCharts.Chart88SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart88SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Chart88SharedShards.MovesGroup002
import Levine.RankThreeLowCharts.Replay0088

namespace Levine.RankThreeLowCharts.Chart88
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 88 0 = 30923 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 88 = 31590 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 9340 9806 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange4 pricesRange5) (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange9 pricesRange10) (SpaceCensus.CensusTable.join pricesRange11 (SpaceCensus.CensusTable.join pricesRange12 pricesRange13))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange14 pricesRange15) (SpaceCensus.CensusTable.join pricesRange16 (SpaceCensus.CensusTable.join pricesRange17 pricesRange18))))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange19 pricesRange20) (SpaceCensus.CensusTable.join pricesRange21 (SpaceCensus.CensusTable.join pricesRange22 pricesRange23))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange24 pricesRange25) (SpaceCensus.CensusTable.join pricesRange26 (SpaceCensus.CensusTable.join pricesRange27 pricesRange28)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange29 pricesRange30) (SpaceCensus.CensusTable.join pricesRange31 (SpaceCensus.CensusTable.join pricesRange32 pricesRange33))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange34 pricesRange35) (SpaceCensus.CensusTable.join pricesRange36 (SpaceCensus.CensusTable.join pricesRange37 pricesRange38))))))

private theorem allMoves : Holds moveAndRange 30923 31590 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 (SpaceCensus.CensusTable.join movesRange3 movesRange4))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange5 (SpaceCensus.CensusTable.join movesRange6 movesRange7)) (SpaceCensus.CensusTable.join movesRange8 (SpaceCensus.CensusTable.join movesRange9 movesRange10))))

private theorem localChecks (id : ℕ) (_ : address 88 id < 116067)
    (h : address 88 id < RankThreeLowData.upper 88) :
    moveTest (address 88 id) = true ∧
      let t := target (flat (address 88 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 88 id = address 88 0 + id := by simp only [address, Nat.add_zero]
  have lo : 30923 ≤ address 88 id := by rw [eq, start]; omega
  have hi : address 88 id < 31590 := by rwa [← stop]
  have paid := allMoves (address 88 id) lo hi
  change (moveTest (address 88 id) && decide
    (9340 ≤ target (flat (address 88 id)) ∧ target (flat (address 88 id)) < 9806)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked88Local : Checked (Archive.basis 3 88) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row88.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 88 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal88
    (row88.sound (by decide) tags88 terminal88 replay88) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index88.hits (RankThreeLowData.stars 88) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index88.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 88 localChecks id ordered f high


#print axioms checked88Local

end Levine.RankThreeLowCharts.Chart88
