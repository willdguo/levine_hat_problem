import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart263SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart263SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart263SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart263SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart263SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart263SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart263SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart263SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart263SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart263SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart263SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart263SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart263SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart263SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart263SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart263SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart263SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart263SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart263SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart263SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart263SharedShards.Moves012
import Levine.RankThreeLowCharts.Replay0263

namespace Levine.RankThreeLowCharts.Chart263
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 263 0 = 53430 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 263 = 54212 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 18062 18150 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange4 pricesRange5) (SpaceCensus.CensusTable.join pricesRange6 pricesRange7)))

private theorem allMoves : Holds moveAndRange 53430 54212 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join movesRange3 (SpaceCensus.CensusTable.join movesRange4 movesRange5))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange6 (SpaceCensus.CensusTable.join movesRange7 movesRange8)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange9 movesRange10) (SpaceCensus.CensusTable.join movesRange11 movesRange12))))

private theorem localChecks (id : ℕ) (_ : address 263 id < 116067)
    (h : address 263 id < RankThreeLowData.upper 263) :
    moveTest (address 263 id) = true ∧
      let t := target (flat (address 263 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 263 id = address 263 0 + id := by simp only [address, Nat.add_zero]
  have lo : 53430 ≤ address 263 id := by rw [eq, start]; omega
  have hi : address 263 id < 54212 := by rwa [← stop]
  have paid := allMoves (address 263 id) lo hi
  change (moveTest (address 263 id) && decide
    (18062 ≤ target (flat (address 263 id)) ∧ target (flat (address 263 id)) < 18150)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked263Local : Checked (Archive.basis 3 263) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row263.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 263 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal263
    (row263.sound (by decide) tags263 terminal263 replay263) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index263.hits (RankThreeLowData.stars 263) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index263.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 263 localChecks id ordered f high


#print axioms checked263Local

end Levine.RankThreeLowCharts.Chart263
