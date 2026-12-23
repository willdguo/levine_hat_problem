import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart986SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart986SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart986SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart986SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart986SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart986SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart986SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart986SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart986SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart986SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart986SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart986SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart986SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart986SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart986SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart986SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart986SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart986SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart986SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart986SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart986SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart986SharedShards.Moves005
import Levine.RankThreeLowCharts.Replay0986

namespace Levine.RankThreeLowCharts.Chart986
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 986 0 = 102916 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 986 = 103284 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 44464 44648 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange4 pricesRange5) (SpaceCensus.CensusTable.join pricesRange6 pricesRange7))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange8 pricesRange9) (SpaceCensus.CensusTable.join pricesRange10 pricesRange11)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange12 pricesRange13) (SpaceCensus.CensusTable.join pricesRange14 pricesRange15))))

private theorem allMoves : Holds moveAndRange 102916 103284 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join movesRange3 (SpaceCensus.CensusTable.join movesRange4 movesRange5)))

private theorem localChecks (id : ℕ) (_ : address 986 id < 116067)
    (h : address 986 id < RankThreeLowData.upper 986) :
    moveTest (address 986 id) = true ∧
      let t := target (flat (address 986 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 986 id = address 986 0 + id := by simp only [address, Nat.add_zero]
  have lo : 102916 ≤ address 986 id := by rw [eq, start]; omega
  have hi : address 986 id < 103284 := by rwa [← stop]
  have paid := allMoves (address 986 id) lo hi
  change (moveTest (address 986 id) && decide
    (44464 ≤ target (flat (address 986 id)) ∧ target (flat (address 986 id)) < 44648)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked986Local : Checked (Archive.basis 3 986) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row986.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 986 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal986
    (row986.sound (by decide) tags986 terminal986 replay986) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index986.hits (RankThreeLowData.stars 986) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index986.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 986 localChecks id ordered f high


#print axioms checked986Local

end Levine.RankThreeLowCharts.Chart986
