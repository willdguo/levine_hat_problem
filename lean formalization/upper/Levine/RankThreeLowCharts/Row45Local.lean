import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart45SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart45SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart45SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart45SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart45SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart45SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart45SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart45SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart45SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart45SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart45SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart45SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart45SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart45SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart45SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart45SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart45SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart45SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart45SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart45SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart45SharedShards.Moves003
import Levine.RankThreeLowCharts.Replay0045

namespace Levine.RankThreeLowCharts.Chart45
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 45 0 = 19812 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 45 = 20016 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 3644 3848 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange4 pricesRange5) (SpaceCensus.CensusTable.join pricesRange6 pricesRange7))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange8 pricesRange9) (SpaceCensus.CensusTable.join pricesRange10 pricesRange11)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange12 pricesRange13) (SpaceCensus.CensusTable.join pricesRange14 (SpaceCensus.CensusTable.join pricesRange15 pricesRange16)))))

private theorem allMoves : Holds moveAndRange 19812 20016 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 movesRange3))

private theorem localChecks (id : ℕ) (_ : address 45 id < 116067)
    (h : address 45 id < RankThreeLowData.upper 45) :
    moveTest (address 45 id) = true ∧
      let t := target (flat (address 45 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 45 id = address 45 0 + id := by simp only [address, Nat.add_zero]
  have lo : 19812 ≤ address 45 id := by rw [eq, start]; omega
  have hi : address 45 id < 20016 := by rwa [← stop]
  have paid := allMoves (address 45 id) lo hi
  change (moveTest (address 45 id) && decide
    (3644 ≤ target (flat (address 45 id)) ∧ target (flat (address 45 id)) < 3848)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked45Local : Checked (Archive.basis 3 45) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row45.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 45 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal45
    (row45.sound (by decide) tags45 terminal45 replay45) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index45.hits (RankThreeLowData.stars 45) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index45.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 45 localChecks id ordered f high


#print axioms checked45Local

end Levine.RankThreeLowCharts.Chart45
