import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart178SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart178SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart178SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart178SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart178SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart178SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart178SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart178SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart178SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart178SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart178SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart178SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart178SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart178SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart178SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart178SharedShards.Moves003
import Levine.RankThreeLowCharts.Replay0178

namespace Levine.RankThreeLowCharts.Chart178
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 178 0 = 41523 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 178 = 41761 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 14035 14170 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join pricesRange3 (SpaceCensus.CensusTable.join pricesRange4 pricesRange5))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8)) (SpaceCensus.CensusTable.join pricesRange9 (SpaceCensus.CensusTable.join pricesRange10 pricesRange11))))

private theorem allMoves : Holds moveAndRange 41523 41761 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 movesRange3))

private theorem localChecks (id : ℕ) (_ : address 178 id < 116067)
    (h : address 178 id < RankThreeLowData.upper 178) :
    moveTest (address 178 id) = true ∧
      let t := target (flat (address 178 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 178 id = address 178 0 + id := by simp only [address, Nat.add_zero]
  have lo : 41523 ≤ address 178 id := by rw [eq, start]; omega
  have hi : address 178 id < 41761 := by rwa [← stop]
  have paid := allMoves (address 178 id) lo hi
  change (moveTest (address 178 id) && decide
    (14035 ≤ target (flat (address 178 id)) ∧ target (flat (address 178 id)) < 14170)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked178Local : Checked (Archive.basis 3 178) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row178.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 178 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal178
    (row178.sound (by decide) tags178 terminal178 replay178) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index178.hits (RankThreeLowData.stars 178) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index178.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 178 localChecks id ordered f high


#print axioms checked178Local

end Levine.RankThreeLowCharts.Chart178
