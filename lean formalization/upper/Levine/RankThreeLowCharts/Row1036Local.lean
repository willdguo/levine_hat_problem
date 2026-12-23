import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart1036SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1036SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1036SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1036SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1036SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart1036SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart1036SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart1036SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart1036SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart1036SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart1036SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart1036SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart1036SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart1036SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart1036SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart1036SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart1036SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart1036SharedShards.Moves013
import Levine.RankThreeLowCharts.Chart1036SharedShards.Moves014
import Levine.RankThreeLowCharts.Chart1036SharedShards.Moves015
import Levine.RankThreeLowCharts.Chart1036SharedShards.Moves016
import Levine.RankThreeLowCharts.Replay1036

namespace Levine.RankThreeLowCharts.Chart1036
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 1036 0 = 105567 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1036 = 106607 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 45281 45324 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3))

private theorem allMoves : Holds moveAndRange 105567 106607 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 movesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange4 movesRange5) (SpaceCensus.CensusTable.join movesRange6 movesRange7))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange8 movesRange9) (SpaceCensus.CensusTable.join movesRange10 movesRange11)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange12 movesRange13) (SpaceCensus.CensusTable.join movesRange14 (SpaceCensus.CensusTable.join movesRange15 movesRange16)))))

private theorem localChecks (id : ℕ) (_ : address 1036 id < 116067)
    (h : address 1036 id < RankThreeLowData.upper 1036) :
    moveTest (address 1036 id) = true ∧
      let t := target (flat (address 1036 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 1036 id = address 1036 0 + id := by simp only [address, Nat.add_zero]
  have lo : 105567 ≤ address 1036 id := by rw [eq, start]; omega
  have hi : address 1036 id < 106607 := by rwa [← stop]
  have paid := allMoves (address 1036 id) lo hi
  change (moveTest (address 1036 id) && decide
    (45281 ≤ target (flat (address 1036 id)) ∧ target (flat (address 1036 id)) < 45324)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked1036Local : Checked (Archive.basis 3 1036) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1036.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1036 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1036
    (row1036.sound (by decide) tags1036 terminal1036 replay1036) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1036.hits (RankThreeLowData.stars 1036) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1036.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 1036 localChecks id ordered f high


#print axioms checked1036Local

end Levine.RankThreeLowCharts.Chart1036
