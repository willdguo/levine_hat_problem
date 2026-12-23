import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart500SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart500SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart500SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart500SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart500SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart500SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart500SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart500SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart500SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart500SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart500SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart500SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart500SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart500SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart500SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart500SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart500SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart500SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart500SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart500SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart500SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart500SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart500SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart500SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart500SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart500SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart500SharedShards.Moves006
import Levine.RankThreeLowCharts.Replay0500

namespace Levine.RankThreeLowCharts.Chart500
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 500 0 = 79166 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 500 = 79610 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 30331 30561 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 (SpaceCensus.CensusTable.join pricesRange3 pricesRange4))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange5 pricesRange6) (SpaceCensus.CensusTable.join pricesRange7 (SpaceCensus.CensusTable.join pricesRange8 pricesRange9)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange10 pricesRange11) (SpaceCensus.CensusTable.join pricesRange12 (SpaceCensus.CensusTable.join pricesRange13 pricesRange14))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange15 pricesRange16) (SpaceCensus.CensusTable.join pricesRange17 (SpaceCensus.CensusTable.join pricesRange18 pricesRange19)))))

private theorem allMoves : Holds moveAndRange 79166 79610 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange3 movesRange4) (SpaceCensus.CensusTable.join movesRange5 movesRange6)))

private theorem localChecks (id : ℕ) (_ : address 500 id < 116067)
    (h : address 500 id < RankThreeLowData.upper 500) :
    moveTest (address 500 id) = true ∧
      let t := target (flat (address 500 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 500 id = address 500 0 + id := by simp only [address, Nat.add_zero]
  have lo : 79166 ≤ address 500 id := by rw [eq, start]; omega
  have hi : address 500 id < 79610 := by rwa [← stop]
  have paid := allMoves (address 500 id) lo hi
  change (moveTest (address 500 id) && decide
    (30331 ≤ target (flat (address 500 id)) ∧ target (flat (address 500 id)) < 30561)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked500Local : Checked (Archive.basis 3 500) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row500.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 500 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal500
    (row500.sound (by decide) tags500 terminal500 replay500) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index500.hits (RankThreeLowData.stars 500) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index500.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 500 localChecks id ordered f high


#print axioms checked500Local

end Levine.RankThreeLowCharts.Chart500
