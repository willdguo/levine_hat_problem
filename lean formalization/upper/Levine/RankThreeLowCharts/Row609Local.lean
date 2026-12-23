import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart609SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart609SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart609SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart609SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart609SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart609SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart609SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart609SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart609SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart609SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart609SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart609SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart609SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart609SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart609SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart609SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart609SharedShards.Moves002
import Levine.RankThreeLowCharts.Replay0609

namespace Levine.RankThreeLowCharts.Chart609
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 609 0 = 86226 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 609 = 86386 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 34880 35040 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange3 pricesRange4) (SpaceCensus.CensusTable.join pricesRange5 pricesRange6))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange7 (SpaceCensus.CensusTable.join pricesRange8 pricesRange9)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange10 pricesRange11) (SpaceCensus.CensusTable.join pricesRange12 pricesRange13))))

private theorem allMoves : Holds moveAndRange 86226 86386 :=
  (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2))

private theorem localChecks (id : ℕ) (_ : address 609 id < 116067)
    (h : address 609 id < RankThreeLowData.upper 609) :
    moveTest (address 609 id) = true ∧
      let t := target (flat (address 609 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 609 id = address 609 0 + id := by simp only [address, Nat.add_zero]
  have lo : 86226 ≤ address 609 id := by rw [eq, start]; omega
  have hi : address 609 id < 86386 := by rwa [← stop]
  have paid := allMoves (address 609 id) lo hi
  change (moveTest (address 609 id) && decide
    (34880 ≤ target (flat (address 609 id)) ∧ target (flat (address 609 id)) < 35040)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked609Local : Checked (Archive.basis 3 609) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row609.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 609 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal609
    (row609.sound (by decide) tags609 terminal609 replay609) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index609.hits (RankThreeLowData.stars 609) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index609.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 609 localChecks id ordered f high


#print axioms checked609Local

end Levine.RankThreeLowCharts.Chart609
