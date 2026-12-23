import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart25SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart25SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart25SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart25SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart25SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart25SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart25SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart25SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart25SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart25SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart25SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart25SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart25SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart25SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart25SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart25SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart25SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart25SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart25SharedShards.Moves006
import Levine.RankThreeLowCharts.Replay0025

namespace Levine.RankThreeLowCharts.Chart25
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 25 0 = 16918 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 25 = 17326 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 2782 2916 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join pricesRange3 (SpaceCensus.CensusTable.join pricesRange4 pricesRange5))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8)) (SpaceCensus.CensusTable.join pricesRange9 (SpaceCensus.CensusTable.join pricesRange10 pricesRange11))))

private theorem allMoves : Holds moveAndRange 16918 17326 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange3 movesRange4) (SpaceCensus.CensusTable.join movesRange5 movesRange6)))

private theorem localChecks (id : ℕ) (_ : address 25 id < 116067)
    (h : address 25 id < RankThreeLowData.upper 25) :
    moveTest (address 25 id) = true ∧
      let t := target (flat (address 25 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 25 id = address 25 0 + id := by simp only [address, Nat.add_zero]
  have lo : 16918 ≤ address 25 id := by rw [eq, start]; omega
  have hi : address 25 id < 17326 := by rwa [← stop]
  have paid := allMoves (address 25 id) lo hi
  change (moveTest (address 25 id) && decide
    (2782 ≤ target (flat (address 25 id)) ∧ target (flat (address 25 id)) < 2916)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked25Local : Checked (Archive.basis 3 25) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row25.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 25 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal25
    (row25.sound (by decide) tags25 terminal25 replay25) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index25.hits (RankThreeLowData.stars 25) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index25.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 25 localChecks id ordered f high


#print axioms checked25Local

end Levine.RankThreeLowCharts.Chart25
