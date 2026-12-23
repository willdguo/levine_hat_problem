import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart190SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart190SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart190SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart190SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart190SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart190SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart190SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart190SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart190SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart190SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart190SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart190SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart190SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart190SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart190SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart190SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart190SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart190SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart190SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart190SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart190SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart190SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart190SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart190SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart190SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart190SharedShards.Moves005
import Levine.RankThreeLowCharts.Replay0190

namespace Levine.RankThreeLowCharts.Chart190
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 190 0 = 43581 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 190 = 43952 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 15792 16028 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 (SpaceCensus.CensusTable.join pricesRange3 pricesRange4))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange5 pricesRange6) (SpaceCensus.CensusTable.join pricesRange7 (SpaceCensus.CensusTable.join pricesRange8 pricesRange9)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange10 pricesRange11) (SpaceCensus.CensusTable.join pricesRange12 (SpaceCensus.CensusTable.join pricesRange13 pricesRange14))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange15 pricesRange16) (SpaceCensus.CensusTable.join pricesRange17 (SpaceCensus.CensusTable.join pricesRange18 pricesRange19)))))

private theorem allMoves : Holds moveAndRange 43581 43952 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join movesRange3 (SpaceCensus.CensusTable.join movesRange4 movesRange5)))

private theorem localChecks (id : ℕ) (_ : address 190 id < 116067)
    (h : address 190 id < RankThreeLowData.upper 190) :
    moveTest (address 190 id) = true ∧
      let t := target (flat (address 190 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 190 id = address 190 0 + id := by simp only [address, Nat.add_zero]
  have lo : 43581 ≤ address 190 id := by rw [eq, start]; omega
  have hi : address 190 id < 43952 := by rwa [← stop]
  have paid := allMoves (address 190 id) lo hi
  change (moveTest (address 190 id) && decide
    (15792 ≤ target (flat (address 190 id)) ∧ target (flat (address 190 id)) < 16028)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked190Local : Checked (Archive.basis 3 190) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row190.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 190 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal190
    (row190.sound (by decide) tags190 terminal190 replay190) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index190.hits (RankThreeLowData.stars 190) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index190.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 190 localChecks id ordered f high


#print axioms checked190Local

end Levine.RankThreeLowCharts.Chart190
