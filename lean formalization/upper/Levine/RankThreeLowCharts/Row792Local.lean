import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart792SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart792SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart792SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart792SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart792SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart792SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart792SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart792SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart792SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart792SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart792SharedShards.Moves006
import Levine.RankThreeLowCharts.Replay0792

namespace Levine.RankThreeLowCharts.Chart792
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 792 0 = 96873 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 792 = 97305 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 41200 41243 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3))

private theorem allMoves : Holds moveAndRange 96873 97305 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange3 movesRange4) (SpaceCensus.CensusTable.join movesRange5 movesRange6)))

private theorem localChecks (id : ℕ) (_ : address 792 id < 116067)
    (h : address 792 id < RankThreeLowData.upper 792) :
    moveTest (address 792 id) = true ∧
      let t := target (flat (address 792 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 792 id = address 792 0 + id := by simp only [address, Nat.add_zero]
  have lo : 96873 ≤ address 792 id := by rw [eq, start]; omega
  have hi : address 792 id < 97305 := by rwa [← stop]
  have paid := allMoves (address 792 id) lo hi
  change (moveTest (address 792 id) && decide
    (41200 ≤ target (flat (address 792 id)) ∧ target (flat (address 792 id)) < 41243)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked792Local : Checked (Archive.basis 3 792) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row792.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 792 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal792
    (row792.sound (by decide) tags792 terminal792 replay792) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index792.hits (RankThreeLowData.stars 792) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index792.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 792 localChecks id ordered f high


#print axioms checked792Local

end Levine.RankThreeLowCharts.Chart792
