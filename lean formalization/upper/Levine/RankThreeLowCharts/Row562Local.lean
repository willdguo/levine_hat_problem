import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart562SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart562SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart562SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart562SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart562SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart562SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart562SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart562SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart562SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart562SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart562SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart562SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart562SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart562SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart562SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart562SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart562SharedShards.Moves002
import Levine.RankThreeLowCharts.Replay0562

namespace Levine.RankThreeLowCharts.Chart562
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 562 0 = 84197 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 562 = 84354 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 33285 33442 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange3 pricesRange4) (SpaceCensus.CensusTable.join pricesRange5 pricesRange6))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange7 (SpaceCensus.CensusTable.join pricesRange8 pricesRange9)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange10 pricesRange11) (SpaceCensus.CensusTable.join pricesRange12 pricesRange13))))

private theorem allMoves : Holds moveAndRange 84197 84354 :=
  (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2))

private theorem localChecks (id : ℕ) (_ : address 562 id < 116067)
    (h : address 562 id < RankThreeLowData.upper 562) :
    moveTest (address 562 id) = true ∧
      let t := target (flat (address 562 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 562 id = address 562 0 + id := by simp only [address, Nat.add_zero]
  have lo : 84197 ≤ address 562 id := by rw [eq, start]; omega
  have hi : address 562 id < 84354 := by rwa [← stop]
  have paid := allMoves (address 562 id) lo hi
  change (moveTest (address 562 id) && decide
    (33285 ≤ target (flat (address 562 id)) ∧ target (flat (address 562 id)) < 33442)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked562Local : Checked (Archive.basis 3 562) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row562.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 562 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal562
    (row562.sound (by decide) tags562 terminal562 replay562) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index562.hits (RankThreeLowData.stars 562) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index562.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 562 localChecks id ordered f high


#print axioms checked562Local

end Levine.RankThreeLowCharts.Chart562
