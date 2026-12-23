import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart770SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart770SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart770SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart770SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart770SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart770SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart770SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart770SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart770SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart770SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart770SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart770SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart770SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart770SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart770SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart770SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart770SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart770SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart770SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart770SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart770SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart770SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart770SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart770SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart770SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart770SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart770SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart770SharedShards.Moves007
import Levine.RankThreeLowCharts.Replay0770

namespace Levine.RankThreeLowCharts.Chart770
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 770 0 = 94623 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 770 = 95083 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 40106 40344 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 (SpaceCensus.CensusTable.join pricesRange3 pricesRange4))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange5 pricesRange6) (SpaceCensus.CensusTable.join pricesRange7 (SpaceCensus.CensusTable.join pricesRange8 pricesRange9)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange10 pricesRange11) (SpaceCensus.CensusTable.join pricesRange12 (SpaceCensus.CensusTable.join pricesRange13 pricesRange14))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange15 pricesRange16) (SpaceCensus.CensusTable.join pricesRange17 (SpaceCensus.CensusTable.join pricesRange18 pricesRange19)))))

private theorem allMoves : Holds moveAndRange 94623 95083 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 movesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange4 movesRange5) (SpaceCensus.CensusTable.join movesRange6 movesRange7)))

private theorem localChecks (id : ℕ) (_ : address 770 id < 116067)
    (h : address 770 id < RankThreeLowData.upper 770) :
    moveTest (address 770 id) = true ∧
      let t := target (flat (address 770 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 770 id = address 770 0 + id := by simp only [address, Nat.add_zero]
  have lo : 94623 ≤ address 770 id := by rw [eq, start]; omega
  have hi : address 770 id < 95083 := by rwa [← stop]
  have paid := allMoves (address 770 id) lo hi
  change (moveTest (address 770 id) && decide
    (40106 ≤ target (flat (address 770 id)) ∧ target (flat (address 770 id)) < 40344)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked770Local : Checked (Archive.basis 3 770) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row770.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 770 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal770
    (row770.sound (by decide) tags770 terminal770 replay770) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index770.hits (RankThreeLowData.stars 770) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index770.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 770 localChecks id ordered f high


#print axioms checked770Local

end Levine.RankThreeLowCharts.Chart770
