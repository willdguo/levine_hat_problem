import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart20SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart20SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart20SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart20SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart20SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart20SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart20SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart20SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart20SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart20SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart20SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart20SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart20SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart20SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart20SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart20SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart20SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart20SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart20SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart20SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart20SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart20SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart20SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart20SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart20SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart20SharedShards.Moves012
import Levine.RankThreeLowCharts.Replay0020

namespace Levine.RankThreeLowCharts.Chart20
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 20 0 = 13962 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 20 = 14792 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 2136 2282 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join pricesRange3 (SpaceCensus.CensusTable.join pricesRange4 pricesRange5))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange9 pricesRange10) (SpaceCensus.CensusTable.join pricesRange11 pricesRange12))))

private theorem allMoves : Holds moveAndRange 13962 14792 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join movesRange3 (SpaceCensus.CensusTable.join movesRange4 movesRange5))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange6 (SpaceCensus.CensusTable.join movesRange7 movesRange8)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange9 movesRange10) (SpaceCensus.CensusTable.join movesRange11 movesRange12))))

private theorem localChecks (id : ℕ) (_ : address 20 id < 116067)
    (h : address 20 id < RankThreeLowData.upper 20) :
    moveTest (address 20 id) = true ∧
      let t := target (flat (address 20 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 20 id = address 20 0 + id := by simp only [address, Nat.add_zero]
  have lo : 13962 ≤ address 20 id := by rw [eq, start]; omega
  have hi : address 20 id < 14792 := by rwa [← stop]
  have paid := allMoves (address 20 id) lo hi
  change (moveTest (address 20 id) && decide
    (2136 ≤ target (flat (address 20 id)) ∧ target (flat (address 20 id)) < 2282)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked20Local : Checked (Archive.basis 3 20) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row20.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 20 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal20
    (row20.sound (by decide) tags20 terminal20 replay20) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index20.hits (RankThreeLowData.stars 20) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index20.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 20 localChecks id ordered f high


#print axioms checked20Local

end Levine.RankThreeLowCharts.Chart20
