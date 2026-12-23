import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart781SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart781SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart781SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart781SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart781SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart781SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart781SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart781SharedShards.PricesGroup007
import Levine.RankThreeLowCharts.Chart781SharedShards.PricesGroup008
import Levine.RankThreeLowCharts.Chart781SharedShards.PricesGroup009
import Levine.RankThreeLowCharts.Chart781SharedShards.PricesGroup010
import Levine.RankThreeLowCharts.Chart781SharedShards.PricesGroup011
import Levine.RankThreeLowCharts.Chart781SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart781SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Chart781SharedShards.MovesGroup002
import Levine.RankThreeLowCharts.Chart781SharedShards.MovesGroup003
import Levine.RankThreeLowCharts.Replay0781

namespace Levine.RankThreeLowCharts.Chart781
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 781 0 = 95259 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 781 = 96079 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 40403 40813 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange4 pricesRange5) (SpaceCensus.CensusTable.join pricesRange6 pricesRange7))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange8 pricesRange9) (SpaceCensus.CensusTable.join pricesRange10 pricesRange11)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange12 pricesRange13) (SpaceCensus.CensusTable.join pricesRange14 (SpaceCensus.CensusTable.join pricesRange15 pricesRange16))))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange17 pricesRange18) (SpaceCensus.CensusTable.join pricesRange19 pricesRange20)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange21 pricesRange22) (SpaceCensus.CensusTable.join pricesRange23 (SpaceCensus.CensusTable.join pricesRange24 pricesRange25)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange26 pricesRange27) (SpaceCensus.CensusTable.join pricesRange28 pricesRange29)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange30 pricesRange31) (SpaceCensus.CensusTable.join pricesRange32 (SpaceCensus.CensusTable.join pricesRange33 pricesRange34))))))

private theorem allMoves : Holds moveAndRange 95259 96079 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join movesRange3 (SpaceCensus.CensusTable.join movesRange4 movesRange5))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange6 (SpaceCensus.CensusTable.join movesRange7 movesRange8)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange9 movesRange10) (SpaceCensus.CensusTable.join movesRange11 movesRange12))))

private theorem localChecks (id : ℕ) (_ : address 781 id < 116067)
    (h : address 781 id < RankThreeLowData.upper 781) :
    moveTest (address 781 id) = true ∧
      let t := target (flat (address 781 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 781 id = address 781 0 + id := by simp only [address, Nat.add_zero]
  have lo : 95259 ≤ address 781 id := by rw [eq, start]; omega
  have hi : address 781 id < 96079 := by rwa [← stop]
  have paid := allMoves (address 781 id) lo hi
  change (moveTest (address 781 id) && decide
    (40403 ≤ target (flat (address 781 id)) ∧ target (flat (address 781 id)) < 40813)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked781Local : Checked (Archive.basis 3 781) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row781.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 781 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal781
    (row781.sound (by decide) tags781 terminal781 replay781) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index781.hits (RankThreeLowData.stars 781) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index781.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 781 localChecks id ordered f high


#print axioms checked781Local

end Levine.RankThreeLowCharts.Chart781
