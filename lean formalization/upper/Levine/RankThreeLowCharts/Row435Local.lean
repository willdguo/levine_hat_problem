import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart435SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart435SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart435SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart435SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart435SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart435SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart435SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart435SharedShards.PricesGroup007
import Levine.RankThreeLowCharts.Chart435SharedShards.PricesGroup008
import Levine.RankThreeLowCharts.Chart435SharedShards.PricesGroup009
import Levine.RankThreeLowCharts.Chart435SharedShards.PricesGroup010
import Levine.RankThreeLowCharts.Chart435SharedShards.PricesGroup011
import Levine.RankThreeLowCharts.Chart435SharedShards.PricesGroup012
import Levine.RankThreeLowCharts.Chart435SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart435SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Chart435SharedShards.MovesGroup002
import Levine.RankThreeLowCharts.Chart435SharedShards.MovesGroup003
import Levine.RankThreeLowCharts.Replay0435

namespace Levine.RankThreeLowCharts.Chart435
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 435 0 = 69466 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 435 = 70386 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 24581 25041 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange4 pricesRange5) (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange9 pricesRange10) (SpaceCensus.CensusTable.join pricesRange11 (SpaceCensus.CensusTable.join pricesRange12 pricesRange13))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange14 pricesRange15) (SpaceCensus.CensusTable.join pricesRange16 (SpaceCensus.CensusTable.join pricesRange17 pricesRange18))))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange19 pricesRange20) (SpaceCensus.CensusTable.join pricesRange21 (SpaceCensus.CensusTable.join pricesRange22 pricesRange23))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange24 pricesRange25) (SpaceCensus.CensusTable.join pricesRange26 (SpaceCensus.CensusTable.join pricesRange27 pricesRange28)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange29 pricesRange30) (SpaceCensus.CensusTable.join pricesRange31 (SpaceCensus.CensusTable.join pricesRange32 pricesRange33))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange34 pricesRange35) (SpaceCensus.CensusTable.join pricesRange36 (SpaceCensus.CensusTable.join pricesRange37 pricesRange38))))))

private theorem allMoves : Holds moveAndRange 69466 70386 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange3 movesRange4) (SpaceCensus.CensusTable.join movesRange5 movesRange6))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange7 movesRange8) (SpaceCensus.CensusTable.join movesRange9 movesRange10)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange11 movesRange12) (SpaceCensus.CensusTable.join movesRange13 movesRange14))))

private theorem localChecks (id : ℕ) (_ : address 435 id < 116067)
    (h : address 435 id < RankThreeLowData.upper 435) :
    moveTest (address 435 id) = true ∧
      let t := target (flat (address 435 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 435 id = address 435 0 + id := by simp only [address, Nat.add_zero]
  have lo : 69466 ≤ address 435 id := by rw [eq, start]; omega
  have hi : address 435 id < 70386 := by rwa [← stop]
  have paid := allMoves (address 435 id) lo hi
  change (moveTest (address 435 id) && decide
    (24581 ≤ target (flat (address 435 id)) ∧ target (flat (address 435 id)) < 25041)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked435Local : Checked (Archive.basis 3 435) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row435.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 435 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal435
    (row435.sound (by decide) tags435 terminal435 replay435) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index435.hits (RankThreeLowData.stars 435) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index435.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 435 localChecks id ordered f high


#print axioms checked435Local

end Levine.RankThreeLowCharts.Chart435
