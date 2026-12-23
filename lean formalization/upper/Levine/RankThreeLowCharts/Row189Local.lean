import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart189SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart189SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart189SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart189SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart189SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart189SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart189SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart189SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart189SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart189SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart189SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart189SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart189SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart189SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart189SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart189SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart189SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart189SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart189SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart189SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart189SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart189SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart189SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart189SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart189SharedShards.Moves006
import Levine.RankThreeLowCharts.Replay0189

namespace Levine.RankThreeLowCharts.Chart189
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 189 0 = 43178 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 189 = 43581 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 15587 15792 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange4 pricesRange5) (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange9 pricesRange10) (SpaceCensus.CensusTable.join pricesRange11 pricesRange12)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange13 pricesRange14) (SpaceCensus.CensusTable.join pricesRange15 (SpaceCensus.CensusTable.join pricesRange16 pricesRange17)))))

private theorem allMoves : Holds moveAndRange 43178 43581 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange3 movesRange4) (SpaceCensus.CensusTable.join movesRange5 movesRange6)))

private theorem localChecks (id : ℕ) (_ : address 189 id < 116067)
    (h : address 189 id < RankThreeLowData.upper 189) :
    moveTest (address 189 id) = true ∧
      let t := target (flat (address 189 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 189 id = address 189 0 + id := by simp only [address, Nat.add_zero]
  have lo : 43178 ≤ address 189 id := by rw [eq, start]; omega
  have hi : address 189 id < 43581 := by rwa [← stop]
  have paid := allMoves (address 189 id) lo hi
  change (moveTest (address 189 id) && decide
    (15587 ≤ target (flat (address 189 id)) ∧ target (flat (address 189 id)) < 15792)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked189Local : Checked (Archive.basis 3 189) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row189.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 189 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal189
    (row189.sound (by decide) tags189 terminal189 replay189) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index189.hits (RankThreeLowData.stars 189) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index189.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 189 localChecks id ordered f high


#print axioms checked189Local

end Levine.RankThreeLowCharts.Chart189
