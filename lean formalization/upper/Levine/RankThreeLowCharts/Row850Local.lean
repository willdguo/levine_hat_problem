import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart850SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart850SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart850SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart850SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart850SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart850SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart850SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart850SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart850SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart850SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart850SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart850SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart850SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart850SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart850SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart850SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart850SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart850SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart850SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart850SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart850SharedShards.Moves008
import Levine.RankThreeLowCharts.Replay0850

namespace Levine.RankThreeLowCharts.Chart850
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 850 0 = 98995 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 850 = 99531 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 42252 42392 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join pricesRange3 (SpaceCensus.CensusTable.join pricesRange4 pricesRange5))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8)) (SpaceCensus.CensusTable.join pricesRange9 (SpaceCensus.CensusTable.join pricesRange10 pricesRange11))))

private theorem allMoves : Holds moveAndRange 98995 99531 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 movesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange4 movesRange5) (SpaceCensus.CensusTable.join movesRange6 (SpaceCensus.CensusTable.join movesRange7 movesRange8))))

private theorem localChecks (id : ℕ) (_ : address 850 id < 116067)
    (h : address 850 id < RankThreeLowData.upper 850) :
    moveTest (address 850 id) = true ∧
      let t := target (flat (address 850 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 850 id = address 850 0 + id := by simp only [address, Nat.add_zero]
  have lo : 98995 ≤ address 850 id := by rw [eq, start]; omega
  have hi : address 850 id < 99531 := by rwa [← stop]
  have paid := allMoves (address 850 id) lo hi
  change (moveTest (address 850 id) && decide
    (42252 ≤ target (flat (address 850 id)) ∧ target (flat (address 850 id)) < 42392)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked850Local : Checked (Archive.basis 3 850) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row850.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 850 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal850
    (row850.sound (by decide) tags850 terminal850 replay850) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index850.hits (RankThreeLowData.stars 850) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index850.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 850 localChecks id ordered f high


#print axioms checked850Local

end Levine.RankThreeLowCharts.Chart850
