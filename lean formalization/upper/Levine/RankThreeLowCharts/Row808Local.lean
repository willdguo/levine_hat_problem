import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart808SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart808SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart808SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart808SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart808SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart808SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart808SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart808SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart808SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart808SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart808SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart808SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart808SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart808SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart808SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart808SharedShards.Moves004
import Levine.RankThreeLowCharts.Replay0808

namespace Levine.RankThreeLowCharts.Chart808
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 808 0 = 97632 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 808 = 97918 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 41452 41573 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 (SpaceCensus.CensusTable.join pricesRange3 pricesRange4))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange5 (SpaceCensus.CensusTable.join pricesRange6 pricesRange7)) (SpaceCensus.CensusTable.join pricesRange8 (SpaceCensus.CensusTable.join pricesRange9 pricesRange10))))

private theorem allMoves : Holds moveAndRange 97632 97918 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 (SpaceCensus.CensusTable.join movesRange3 movesRange4)))

private theorem localChecks (id : ℕ) (_ : address 808 id < 116067)
    (h : address 808 id < RankThreeLowData.upper 808) :
    moveTest (address 808 id) = true ∧
      let t := target (flat (address 808 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 808 id = address 808 0 + id := by simp only [address, Nat.add_zero]
  have lo : 97632 ≤ address 808 id := by rw [eq, start]; omega
  have hi : address 808 id < 97918 := by rwa [← stop]
  have paid := allMoves (address 808 id) lo hi
  change (moveTest (address 808 id) && decide
    (41452 ≤ target (flat (address 808 id)) ∧ target (flat (address 808 id)) < 41573)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked808Local : Checked (Archive.basis 3 808) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row808.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 808 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal808
    (row808.sound (by decide) tags808 terminal808 replay808) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index808.hits (RankThreeLowData.stars 808) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index808.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 808 localChecks id ordered f high


#print axioms checked808Local

end Levine.RankThreeLowCharts.Chart808
