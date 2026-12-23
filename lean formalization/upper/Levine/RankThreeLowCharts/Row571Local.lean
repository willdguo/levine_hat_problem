import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart571SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart571SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart571SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart571SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart571SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart571SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart571SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart571SharedShards.PricesGroup007
import Levine.RankThreeLowCharts.Chart571SharedShards.PricesGroup008
import Levine.RankThreeLowCharts.Chart571SharedShards.PricesGroup009
import Levine.RankThreeLowCharts.Chart571SharedShards.PricesGroup010
import Levine.RankThreeLowCharts.Chart571SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart571SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Replay0571

namespace Levine.RankThreeLowCharts.Chart571
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 571 0 = 84677 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 571 = 85066 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 33737 34126 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange4 pricesRange5) (SpaceCensus.CensusTable.join pricesRange6 pricesRange7))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange8 pricesRange9) (SpaceCensus.CensusTable.join pricesRange10 pricesRange11)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange12 pricesRange13) (SpaceCensus.CensusTable.join pricesRange14 pricesRange15)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange16 pricesRange17) (SpaceCensus.CensusTable.join pricesRange18 pricesRange19)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange20 pricesRange21) (SpaceCensus.CensusTable.join pricesRange22 pricesRange23))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange24 pricesRange25) (SpaceCensus.CensusTable.join pricesRange26 pricesRange27)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange28 pricesRange29) (SpaceCensus.CensusTable.join pricesRange30 (SpaceCensus.CensusTable.join pricesRange31 pricesRange32))))))

private theorem allMoves : Holds moveAndRange 84677 85066 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange3 movesRange4) (SpaceCensus.CensusTable.join movesRange5 movesRange6)))

private theorem localChecks (id : ℕ) (_ : address 571 id < 116067)
    (h : address 571 id < RankThreeLowData.upper 571) :
    moveTest (address 571 id) = true ∧
      let t := target (flat (address 571 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 571 id = address 571 0 + id := by simp only [address, Nat.add_zero]
  have lo : 84677 ≤ address 571 id := by rw [eq, start]; omega
  have hi : address 571 id < 85066 := by rwa [← stop]
  have paid := allMoves (address 571 id) lo hi
  change (moveTest (address 571 id) && decide
    (33737 ≤ target (flat (address 571 id)) ∧ target (flat (address 571 id)) < 34126)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked571Local : Checked (Archive.basis 3 571) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row571.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 571 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal571
    (row571.sound (by decide) tags571 terminal571 replay571) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index571.hits (RankThreeLowData.stars 571) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index571.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 571 localChecks id ordered f high


#print axioms checked571Local

end Levine.RankThreeLowCharts.Chart571
