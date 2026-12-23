import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart267SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart267SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart267SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart267SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart267SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart267SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart267SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart267SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart267SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart267SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart267SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart267SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart267SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart267SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart267SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart267SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart267SharedShards.Moves004
import Levine.RankThreeLowCharts.Replay0267

namespace Levine.RankThreeLowCharts.Chart267
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 267 0 = 56171 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 267 = 56459 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 18541 18685 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join pricesRange3 (SpaceCensus.CensusTable.join pricesRange4 pricesRange5))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8)) (SpaceCensus.CensusTable.join pricesRange9 (SpaceCensus.CensusTable.join pricesRange10 pricesRange11))))

private theorem allMoves : Holds moveAndRange 56171 56459 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 (SpaceCensus.CensusTable.join movesRange3 movesRange4)))

private theorem localChecks (id : ℕ) (_ : address 267 id < 116067)
    (h : address 267 id < RankThreeLowData.upper 267) :
    moveTest (address 267 id) = true ∧
      let t := target (flat (address 267 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 267 id = address 267 0 + id := by simp only [address, Nat.add_zero]
  have lo : 56171 ≤ address 267 id := by rw [eq, start]; omega
  have hi : address 267 id < 56459 := by rwa [← stop]
  have paid := allMoves (address 267 id) lo hi
  change (moveTest (address 267 id) && decide
    (18541 ≤ target (flat (address 267 id)) ∧ target (flat (address 267 id)) < 18685)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked267Local : Checked (Archive.basis 3 267) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row267.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 267 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal267
    (row267.sound (by decide) tags267 terminal267 replay267) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index267.hits (RankThreeLowData.stars 267) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index267.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 267 localChecks id ordered f high


#print axioms checked267Local

end Levine.RankThreeLowCharts.Chart267
