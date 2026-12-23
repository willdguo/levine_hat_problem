import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart99SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart99SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart99SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart99SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart99SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart99SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart99SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart99SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart99SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart99SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart99SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart99SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart99SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart99SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart99SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart99SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart99SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart99SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart99SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart99SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart99SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart99SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart99SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart99SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart99SharedShards.Moves008
import Levine.RankThreeLowCharts.Replay0099

namespace Levine.RankThreeLowCharts.Chart99
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 99 0 = 33088 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 99 = 33634 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 10495 10684 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange4 pricesRange5) (SpaceCensus.CensusTable.join pricesRange6 pricesRange7))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange8 pricesRange9) (SpaceCensus.CensusTable.join pricesRange10 pricesRange11)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange12 pricesRange13) (SpaceCensus.CensusTable.join pricesRange14 pricesRange15))))

private theorem allMoves : Holds moveAndRange 33088 33634 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 movesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange4 movesRange5) (SpaceCensus.CensusTable.join movesRange6 (SpaceCensus.CensusTable.join movesRange7 movesRange8))))

private theorem localChecks (id : ℕ) (_ : address 99 id < 116067)
    (h : address 99 id < RankThreeLowData.upper 99) :
    moveTest (address 99 id) = true ∧
      let t := target (flat (address 99 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 99 id = address 99 0 + id := by simp only [address, Nat.add_zero]
  have lo : 33088 ≤ address 99 id := by rw [eq, start]; omega
  have hi : address 99 id < 33634 := by rwa [← stop]
  have paid := allMoves (address 99 id) lo hi
  change (moveTest (address 99 id) && decide
    (10495 ≤ target (flat (address 99 id)) ∧ target (flat (address 99 id)) < 10684)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked99Local : Checked (Archive.basis 3 99) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row99.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 99 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal99
    (row99.sound (by decide) tags99 terminal99 replay99) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index99.hits (RankThreeLowData.stars 99) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index99.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 99 localChecks id ordered f high


#print axioms checked99Local

end Levine.RankThreeLowCharts.Chart99
