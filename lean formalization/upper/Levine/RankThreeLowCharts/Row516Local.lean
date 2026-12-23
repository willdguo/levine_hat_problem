import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart516SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart516SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart516SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart516SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart516SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart516SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart516SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart516SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart516SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart516SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart516SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart516SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart516SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart516SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart516SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart516SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart516SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart516SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart516SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart516SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart516SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart516SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart516SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart516SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart516SharedShards.Moves013
import Levine.RankThreeLowCharts.Replay0516

namespace Levine.RankThreeLowCharts.Chart516
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 516 0 = 80957 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 516 = 81831 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 30938 31060 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 (SpaceCensus.CensusTable.join pricesRange3 pricesRange4))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange5 (SpaceCensus.CensusTable.join pricesRange6 pricesRange7)) (SpaceCensus.CensusTable.join pricesRange8 (SpaceCensus.CensusTable.join pricesRange9 pricesRange10))))

private theorem allMoves : Holds moveAndRange 80957 81831 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange3 movesRange4) (SpaceCensus.CensusTable.join movesRange5 movesRange6))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange7 (SpaceCensus.CensusTable.join movesRange8 movesRange9)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange10 movesRange11) (SpaceCensus.CensusTable.join movesRange12 movesRange13))))

private theorem localChecks (id : ℕ) (_ : address 516 id < 116067)
    (h : address 516 id < RankThreeLowData.upper 516) :
    moveTest (address 516 id) = true ∧
      let t := target (flat (address 516 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 516 id = address 516 0 + id := by simp only [address, Nat.add_zero]
  have lo : 80957 ≤ address 516 id := by rw [eq, start]; omega
  have hi : address 516 id < 81831 := by rwa [← stop]
  have paid := allMoves (address 516 id) lo hi
  change (moveTest (address 516 id) && decide
    (30938 ≤ target (flat (address 516 id)) ∧ target (flat (address 516 id)) < 31060)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked516Local : Checked (Archive.basis 3 516) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row516.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 516 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal516
    (row516.sound (by decide) tags516 terminal516 replay516) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index516.hits (RankThreeLowData.stars 516) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index516.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 516 localChecks id ordered f high


#print axioms checked516Local

end Levine.RankThreeLowCharts.Chart516
