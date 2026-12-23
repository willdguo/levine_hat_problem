import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart14SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart14SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart14SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart14SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart14SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart14SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart14SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart14SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart14SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart14SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart14SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart14SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart14SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart14SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart14SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart14SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart14SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart14SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart14SharedShards.Moves009
import Levine.RankThreeLowCharts.Replay0014

namespace Levine.RankThreeLowCharts.Chart14
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 14 0 = 12996 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 14 = 13592 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 1914 2014 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange4 pricesRange5) (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8))))

private theorem allMoves : Holds moveAndRange 12996 13592 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 (SpaceCensus.CensusTable.join movesRange3 movesRange4))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange5 movesRange6) (SpaceCensus.CensusTable.join movesRange7 (SpaceCensus.CensusTable.join movesRange8 movesRange9))))

private theorem localChecks (id : ℕ) (_ : address 14 id < 116067)
    (h : address 14 id < RankThreeLowData.upper 14) :
    moveTest (address 14 id) = true ∧
      let t := target (flat (address 14 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 14 id = address 14 0 + id := by simp only [address, Nat.add_zero]
  have lo : 12996 ≤ address 14 id := by rw [eq, start]; omega
  have hi : address 14 id < 13592 := by rwa [← stop]
  have paid := allMoves (address 14 id) lo hi
  change (moveTest (address 14 id) && decide
    (1914 ≤ target (flat (address 14 id)) ∧ target (flat (address 14 id)) < 2014)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked14Local : Checked (Archive.basis 3 14) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row14.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 14 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal14
    (row14.sound (by decide) tags14 terminal14 replay14) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index14.hits (RankThreeLowData.stars 14) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index14.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 14 localChecks id ordered f high


#print axioms checked14Local

end Levine.RankThreeLowCharts.Chart14
