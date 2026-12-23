import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart235SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart235SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart235SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart235SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart235SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart235SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart235SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart235SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart235SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart235SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart235SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart235SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart235SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart235SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart235SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart235SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart235SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart235SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart235SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart235SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart235SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart235SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart235SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart235SharedShards.Moves013
import Levine.RankThreeLowCharts.Replay0235

namespace Levine.RankThreeLowCharts.Chart235
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 235 0 = 47295 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 235 = 48158 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 16792 16903 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 (SpaceCensus.CensusTable.join pricesRange3 pricesRange4))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange5 pricesRange6) (SpaceCensus.CensusTable.join pricesRange7 (SpaceCensus.CensusTable.join pricesRange8 pricesRange9))))

private theorem allMoves : Holds moveAndRange 47295 48158 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange3 movesRange4) (SpaceCensus.CensusTable.join movesRange5 movesRange6))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange7 (SpaceCensus.CensusTable.join movesRange8 movesRange9)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange10 movesRange11) (SpaceCensus.CensusTable.join movesRange12 movesRange13))))

private theorem localChecks (id : ℕ) (_ : address 235 id < 116067)
    (h : address 235 id < RankThreeLowData.upper 235) :
    moveTest (address 235 id) = true ∧
      let t := target (flat (address 235 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 235 id = address 235 0 + id := by simp only [address, Nat.add_zero]
  have lo : 47295 ≤ address 235 id := by rw [eq, start]; omega
  have hi : address 235 id < 48158 := by rwa [← stop]
  have paid := allMoves (address 235 id) lo hi
  change (moveTest (address 235 id) && decide
    (16792 ≤ target (flat (address 235 id)) ∧ target (flat (address 235 id)) < 16903)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked235Local : Checked (Archive.basis 3 235) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row235.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 235 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal235
    (row235.sound (by decide) tags235 terminal235 replay235) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index235.hits (RankThreeLowData.stars 235) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index235.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 235 localChecks id ordered f high


#print axioms checked235Local

end Levine.RankThreeLowCharts.Chart235
