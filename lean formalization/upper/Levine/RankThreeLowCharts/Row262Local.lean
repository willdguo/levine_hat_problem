import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart262SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart262SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart262SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart262SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart262SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart262SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart262SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart262SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart262SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart262SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart262SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart262SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart262SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart262SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart262SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart262SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart262SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart262SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart262SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart262SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart262SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart262SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart262SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart262SharedShards.Moves013
import Levine.RankThreeLowCharts.Chart262SharedShards.Moves014
import Levine.RankThreeLowCharts.Chart262SharedShards.Moves015
import Levine.RankThreeLowCharts.Replay0262

namespace Levine.RankThreeLowCharts.Chart262
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 262 0 = 52408 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 262 = 53430 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 17945 18062 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 (SpaceCensus.CensusTable.join pricesRange3 pricesRange4))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange5 pricesRange6) (SpaceCensus.CensusTable.join pricesRange7 (SpaceCensus.CensusTable.join pricesRange8 pricesRange9))))

private theorem allMoves : Holds moveAndRange 52408 53430 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 movesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange4 movesRange5) (SpaceCensus.CensusTable.join movesRange6 movesRange7))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange8 movesRange9) (SpaceCensus.CensusTable.join movesRange10 movesRange11)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange12 movesRange13) (SpaceCensus.CensusTable.join movesRange14 movesRange15))))

private theorem localChecks (id : ℕ) (_ : address 262 id < 116067)
    (h : address 262 id < RankThreeLowData.upper 262) :
    moveTest (address 262 id) = true ∧
      let t := target (flat (address 262 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 262 id = address 262 0 + id := by simp only [address, Nat.add_zero]
  have lo : 52408 ≤ address 262 id := by rw [eq, start]; omega
  have hi : address 262 id < 53430 := by rwa [← stop]
  have paid := allMoves (address 262 id) lo hi
  change (moveTest (address 262 id) && decide
    (17945 ≤ target (flat (address 262 id)) ∧ target (flat (address 262 id)) < 18062)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked262Local : Checked (Archive.basis 3 262) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row262.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 262 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal262
    (row262.sound (by decide) tags262 terminal262 replay262) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index262.hits (RankThreeLowData.stars 262) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index262.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 262 localChecks id ordered f high


#print axioms checked262Local

end Levine.RankThreeLowCharts.Chart262
