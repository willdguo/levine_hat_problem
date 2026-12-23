import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart368SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart368SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart368SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart368SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart368SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart368SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart368SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart368SharedShards.PricesGroup007
import Levine.RankThreeLowCharts.Chart368SharedShards.PricesGroup008
import Levine.RankThreeLowCharts.Chart368SharedShards.PricesGroup009
import Levine.RankThreeLowCharts.Chart368SharedShards.PricesGroup010
import Levine.RankThreeLowCharts.Chart368SharedShards.PricesGroup011
import Levine.RankThreeLowCharts.Chart368SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart368SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Chart368SharedShards.MovesGroup002
import Levine.RankThreeLowCharts.Replay0368

namespace Levine.RankThreeLowCharts.Chart368
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 368 0 = 62781 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 368 = 63382 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 21256 21671 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange4 pricesRange5) (SpaceCensus.CensusTable.join pricesRange6 pricesRange7))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange8 pricesRange9) (SpaceCensus.CensusTable.join pricesRange10 pricesRange11)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange12 pricesRange13) (SpaceCensus.CensusTable.join pricesRange14 (SpaceCensus.CensusTable.join pricesRange15 pricesRange16))))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange17 pricesRange18) (SpaceCensus.CensusTable.join pricesRange19 pricesRange20)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange21 pricesRange22) (SpaceCensus.CensusTable.join pricesRange23 (SpaceCensus.CensusTable.join pricesRange24 pricesRange25)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange26 pricesRange27) (SpaceCensus.CensusTable.join pricesRange28 pricesRange29)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange30 pricesRange31) (SpaceCensus.CensusTable.join pricesRange32 (SpaceCensus.CensusTable.join pricesRange33 pricesRange34))))))

private theorem allMoves : Holds moveAndRange 62781 63382 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 (SpaceCensus.CensusTable.join movesRange3 movesRange4))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange5 movesRange6) (SpaceCensus.CensusTable.join movesRange7 (SpaceCensus.CensusTable.join movesRange8 movesRange9))))

private theorem localChecks (id : ℕ) (_ : address 368 id < 116067)
    (h : address 368 id < RankThreeLowData.upper 368) :
    moveTest (address 368 id) = true ∧
      let t := target (flat (address 368 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 368 id = address 368 0 + id := by simp only [address, Nat.add_zero]
  have lo : 62781 ≤ address 368 id := by rw [eq, start]; omega
  have hi : address 368 id < 63382 := by rwa [← stop]
  have paid := allMoves (address 368 id) lo hi
  change (moveTest (address 368 id) && decide
    (21256 ≤ target (flat (address 368 id)) ∧ target (flat (address 368 id)) < 21671)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked368Local : Checked (Archive.basis 3 368) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row368.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 368 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal368
    (row368.sound (by decide) tags368 terminal368 replay368) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index368.hits (RankThreeLowData.stars 368) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index368.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 368 localChecks id ordered f high


#print axioms checked368Local

end Levine.RankThreeLowCharts.Chart368
