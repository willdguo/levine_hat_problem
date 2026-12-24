import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart465SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart465SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart465SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart465SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart465SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart465SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart465SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart465SharedShards.PricesGroup007
import Levine.RankThreeLowCharts.Chart465SharedShards.PricesGroup008
import Levine.RankThreeLowCharts.Chart465SharedShards.PricesGroup009
import Levine.RankThreeLowCharts.Chart465SharedShards.PricesGroup010
import Levine.RankThreeLowCharts.Chart465SharedShards.PricesGroup011
import Levine.RankThreeLowCharts.Chart465SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart465SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Chart465SharedShards.MovesGroup002
import Levine.RankThreeLowCharts.Chart465SharedShards.MovesGroup003
import Levine.RankThreeLowCharts.Replay0465

namespace Levine.RankThreeLowCharts.Chart465
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 465 0 = 74293 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 465 = 75117 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 27741 28163 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange4 pricesRange5) (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange9 pricesRange10) (SpaceCensus.CensusTable.join pricesRange11 pricesRange12)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange13 pricesRange14) (SpaceCensus.CensusTable.join pricesRange15 (SpaceCensus.CensusTable.join pricesRange16 pricesRange17))))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange18 pricesRange19) (SpaceCensus.CensusTable.join pricesRange20 pricesRange21)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange22 pricesRange23) (SpaceCensus.CensusTable.join pricesRange24 (SpaceCensus.CensusTable.join pricesRange25 pricesRange26)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange27 pricesRange28) (SpaceCensus.CensusTable.join pricesRange29 pricesRange30)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange31 pricesRange32) (SpaceCensus.CensusTable.join pricesRange33 (SpaceCensus.CensusTable.join pricesRange34 pricesRange35))))))

private theorem allMoves : Holds moveAndRange 74293 75117 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join movesRange3 (SpaceCensus.CensusTable.join movesRange4 movesRange5))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange6 (SpaceCensus.CensusTable.join movesRange7 movesRange8)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange9 movesRange10) (SpaceCensus.CensusTable.join movesRange11 movesRange12))))

private theorem localChecks (id : ℕ) (_ : address 465 id < 116067)
    (h : address 465 id < RankThreeLowData.upper 465) :
    moveTest (address 465 id) = true ∧
      let t := target (flat (address 465 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 465 id = address 465 0 + id := by simp only [address, Nat.add_zero]
  have lo : 74293 ≤ address 465 id := by rw [eq, start]; omega
  have hi : address 465 id < 75117 := by rwa [← stop]
  have paid := allMoves (address 465 id) lo hi
  change (moveTest (address 465 id) && decide
    (27741 ≤ target (flat (address 465 id)) ∧ target (flat (address 465 id)) < 28163)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked465Local : Checked (Archive.basis 3 465) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row465.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 465 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal465
    (row465.sound (by decide) tags465 terminal465 replay465) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index465.hits (RankThreeLowData.stars 465) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index465.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 465 localChecks id ordered f high


#print axioms checked465Local

end Levine.RankThreeLowCharts.Chart465
