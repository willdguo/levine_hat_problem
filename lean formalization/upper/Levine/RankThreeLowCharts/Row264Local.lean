import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart264SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart264SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart264SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart264SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart264SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart264SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart264SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart264SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart264SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart264SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart264SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart264SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart264SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart264SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart264SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart264SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart264SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart264SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart264SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart264SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart264SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart264SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart264SharedShards.Moves013
import Levine.RankThreeLowCharts.Chart264SharedShards.Moves014
import Levine.RankThreeLowCharts.Chart264SharedShards.Moves015
import Levine.RankThreeLowCharts.Replay0264

namespace Levine.RankThreeLowCharts.Chart264
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 264 0 = 54212 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 264 = 55197 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 18150 18256 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange4 pricesRange5) (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8))))

private theorem allMoves : Holds moveAndRange 54212 55197 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 movesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange4 movesRange5) (SpaceCensus.CensusTable.join movesRange6 movesRange7))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange8 movesRange9) (SpaceCensus.CensusTable.join movesRange10 movesRange11)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange12 movesRange13) (SpaceCensus.CensusTable.join movesRange14 movesRange15))))

private theorem localChecks (id : ℕ) (_ : address 264 id < 116067)
    (h : address 264 id < RankThreeLowData.upper 264) :
    moveTest (address 264 id) = true ∧
      let t := target (flat (address 264 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 264 id = address 264 0 + id := by simp only [address, Nat.add_zero]
  have lo : 54212 ≤ address 264 id := by rw [eq, start]; omega
  have hi : address 264 id < 55197 := by rwa [← stop]
  have paid := allMoves (address 264 id) lo hi
  change (moveTest (address 264 id) && decide
    (18150 ≤ target (flat (address 264 id)) ∧ target (flat (address 264 id)) < 18256)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked264Local : Checked (Archive.basis 3 264) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row264.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 264 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal264
    (row264.sound (by decide) tags264 terminal264 replay264) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index264.hits (RankThreeLowData.stars 264) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index264.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 264 localChecks id ordered f high


#print axioms checked264Local

end Levine.RankThreeLowCharts.Chart264
