import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart790SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart790SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart790SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart790SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart790SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart790SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart790SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart790SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart790SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart790SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart790SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart790SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart790SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart790SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart790SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart790SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart790SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart790SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart790SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart790SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart790SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart790SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart790SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart790SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart790SharedShards.Moves005
import Levine.RankThreeLowCharts.Replay0790

namespace Levine.RankThreeLowCharts.Chart790
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 790 0 = 96405 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 790 = 96787 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 40923 41144 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange4 pricesRange5) (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange9 pricesRange10) (SpaceCensus.CensusTable.join pricesRange11 (SpaceCensus.CensusTable.join pricesRange12 pricesRange13))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange14 pricesRange15) (SpaceCensus.CensusTable.join pricesRange16 (SpaceCensus.CensusTable.join pricesRange17 pricesRange18)))))

private theorem allMoves : Holds moveAndRange 96405 96787 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join movesRange3 (SpaceCensus.CensusTable.join movesRange4 movesRange5)))

private theorem localChecks (id : ℕ) (_ : address 790 id < 116067)
    (h : address 790 id < RankThreeLowData.upper 790) :
    moveTest (address 790 id) = true ∧
      let t := target (flat (address 790 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 790 id = address 790 0 + id := by simp only [address, Nat.add_zero]
  have lo : 96405 ≤ address 790 id := by rw [eq, start]; omega
  have hi : address 790 id < 96787 := by rwa [← stop]
  have paid := allMoves (address 790 id) lo hi
  change (moveTest (address 790 id) && decide
    (40923 ≤ target (flat (address 790 id)) ∧ target (flat (address 790 id)) < 41144)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked790Local : Checked (Archive.basis 3 790) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row790.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 790 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal790
    (row790.sound (by decide) tags790 terminal790 replay790) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index790.hits (RankThreeLowData.stars 790) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index790.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 790 localChecks id ordered f high


#print axioms checked790Local

end Levine.RankThreeLowCharts.Chart790
