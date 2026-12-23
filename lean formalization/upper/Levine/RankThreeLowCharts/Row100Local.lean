import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart100SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart100SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart100SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart100SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart100SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart100SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart100SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart100SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart100SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart100SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart100SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart100SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart100SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart100SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart100SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart100SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart100SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart100SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart100SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart100SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart100SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart100SharedShards.Moves007
import Levine.RankThreeLowCharts.Replay0100

namespace Levine.RankThreeLowCharts.Chart100
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 100 0 = 33634 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 100 = 34122 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 10684 10845 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange3 pricesRange4) (SpaceCensus.CensusTable.join pricesRange5 pricesRange6))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange7 (SpaceCensus.CensusTable.join pricesRange8 pricesRange9)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange10 pricesRange11) (SpaceCensus.CensusTable.join pricesRange12 pricesRange13))))

private theorem allMoves : Holds moveAndRange 33634 34122 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 movesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange4 movesRange5) (SpaceCensus.CensusTable.join movesRange6 movesRange7)))

private theorem localChecks (id : ℕ) (_ : address 100 id < 116067)
    (h : address 100 id < RankThreeLowData.upper 100) :
    moveTest (address 100 id) = true ∧
      let t := target (flat (address 100 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 100 id = address 100 0 + id := by simp only [address, Nat.add_zero]
  have lo : 33634 ≤ address 100 id := by rw [eq, start]; omega
  have hi : address 100 id < 34122 := by rwa [← stop]
  have paid := allMoves (address 100 id) lo hi
  change (moveTest (address 100 id) && decide
    (10684 ≤ target (flat (address 100 id)) ∧ target (flat (address 100 id)) < 10845)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked100Local : Checked (Archive.basis 3 100) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row100.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 100 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal100
    (row100.sound (by decide) tags100 terminal100 replay100) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index100.hits (RankThreeLowData.stars 100) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index100.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 100 localChecks id ordered f high


#print axioms checked100Local

end Levine.RankThreeLowCharts.Chart100
