import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart631SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart631SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart631SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart631SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart631SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart631SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart631SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart631SharedShards.PricesGroup007
import Levine.RankThreeLowCharts.Chart631SharedShards.PricesGroup008
import Levine.RankThreeLowCharts.Chart631SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart631SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Chart631SharedShards.MovesGroup002
import Levine.RankThreeLowCharts.Replay0631

namespace Levine.RankThreeLowCharts.Chart631
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 631 0 = 87765 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 631 = 88331 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 35630 35935 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join pricesRange3 (SpaceCensus.CensusTable.join pricesRange4 pricesRange5))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange9 pricesRange10) (SpaceCensus.CensusTable.join pricesRange11 pricesRange12)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange13 (SpaceCensus.CensusTable.join pricesRange14 pricesRange15)) (SpaceCensus.CensusTable.join pricesRange16 (SpaceCensus.CensusTable.join pricesRange17 pricesRange18))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange19 (SpaceCensus.CensusTable.join pricesRange20 pricesRange21)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange22 pricesRange23) (SpaceCensus.CensusTable.join pricesRange24 pricesRange25)))))

private theorem allMoves : Holds moveAndRange 87765 88331 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 movesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange4 movesRange5) (SpaceCensus.CensusTable.join movesRange6 (SpaceCensus.CensusTable.join movesRange7 movesRange8))))

private theorem localChecks (id : ℕ) (_ : address 631 id < 116067)
    (h : address 631 id < RankThreeLowData.upper 631) :
    moveTest (address 631 id) = true ∧
      let t := target (flat (address 631 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 631 id = address 631 0 + id := by simp only [address, Nat.add_zero]
  have lo : 87765 ≤ address 631 id := by rw [eq, start]; omega
  have hi : address 631 id < 88331 := by rwa [← stop]
  have paid := allMoves (address 631 id) lo hi
  change (moveTest (address 631 id) && decide
    (35630 ≤ target (flat (address 631 id)) ∧ target (flat (address 631 id)) < 35935)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked631Local : Checked (Archive.basis 3 631) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row631.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 631 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal631
    (row631.sound (by decide) tags631 terminal631 replay631) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index631.hits (RankThreeLowData.stars 631) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index631.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 631 localChecks id ordered f high


#print axioms checked631Local

end Levine.RankThreeLowCharts.Chart631
