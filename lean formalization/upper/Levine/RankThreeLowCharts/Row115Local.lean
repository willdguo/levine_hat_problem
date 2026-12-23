import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart115SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart115SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart115SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart115SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart115SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart115SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart115SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart115SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart115SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart115SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart115SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart115SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart115SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart115SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart115SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart115SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart115SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart115SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart115SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart115SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart115SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart115SharedShards.Moves013
import Levine.RankThreeLowCharts.Chart115SharedShards.Moves014
import Levine.RankThreeLowCharts.Chart115SharedShards.Moves015
import Levine.RankThreeLowCharts.Chart115SharedShards.Moves016
import Levine.RankThreeLowCharts.Chart115SharedShards.Moves017
import Levine.RankThreeLowCharts.Replay0115

namespace Levine.RankThreeLowCharts.Chart115
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 115 0 = 36437 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 115 = 37573 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 11069 11157 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange4 pricesRange5) (SpaceCensus.CensusTable.join pricesRange6 pricesRange7)))

private theorem allMoves : Holds moveAndRange 36437 37573 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 movesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange4 movesRange5) (SpaceCensus.CensusTable.join movesRange6 (SpaceCensus.CensusTable.join movesRange7 movesRange8)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange9 movesRange10) (SpaceCensus.CensusTable.join movesRange11 movesRange12)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange13 movesRange14) (SpaceCensus.CensusTable.join movesRange15 (SpaceCensus.CensusTable.join movesRange16 movesRange17)))))

private theorem localChecks (id : ℕ) (_ : address 115 id < 116067)
    (h : address 115 id < RankThreeLowData.upper 115) :
    moveTest (address 115 id) = true ∧
      let t := target (flat (address 115 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 115 id = address 115 0 + id := by simp only [address, Nat.add_zero]
  have lo : 36437 ≤ address 115 id := by rw [eq, start]; omega
  have hi : address 115 id < 37573 := by rwa [← stop]
  have paid := allMoves (address 115 id) lo hi
  change (moveTest (address 115 id) && decide
    (11069 ≤ target (flat (address 115 id)) ∧ target (flat (address 115 id)) < 11157)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked115Local : Checked (Archive.basis 3 115) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row115.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 115 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal115
    (row115.sound (by decide) tags115 terminal115 replay115) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index115.hits (RankThreeLowData.stars 115) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index115.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 115 localChecks id ordered f high


#print axioms checked115Local

end Levine.RankThreeLowCharts.Chart115
