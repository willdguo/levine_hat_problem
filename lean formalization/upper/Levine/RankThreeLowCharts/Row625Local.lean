import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart625SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart625SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart625SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart625SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart625SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart625SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart625SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart625SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart625SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart625SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart625SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart625SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart625SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart625SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart625SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart625SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart625SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart625SharedShards.Moves005
import Levine.RankThreeLowCharts.Replay0625

namespace Levine.RankThreeLowCharts.Chart625
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 625 0 = 87221 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 625 = 87595 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 35422 35557 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join pricesRange3 (SpaceCensus.CensusTable.join pricesRange4 pricesRange5))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8)) (SpaceCensus.CensusTable.join pricesRange9 (SpaceCensus.CensusTable.join pricesRange10 pricesRange11))))

private theorem allMoves : Holds moveAndRange 87221 87595 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join movesRange3 (SpaceCensus.CensusTable.join movesRange4 movesRange5)))

private theorem localChecks (id : ℕ) (_ : address 625 id < 116067)
    (h : address 625 id < RankThreeLowData.upper 625) :
    moveTest (address 625 id) = true ∧
      let t := target (flat (address 625 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 625 id = address 625 0 + id := by simp only [address, Nat.add_zero]
  have lo : 87221 ≤ address 625 id := by rw [eq, start]; omega
  have hi : address 625 id < 87595 := by rwa [← stop]
  have paid := allMoves (address 625 id) lo hi
  change (moveTest (address 625 id) && decide
    (35422 ≤ target (flat (address 625 id)) ∧ target (flat (address 625 id)) < 35557)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked625Local : Checked (Archive.basis 3 625) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row625.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 625 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal625
    (row625.sound (by decide) tags625 terminal625 replay625) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index625.hits (RankThreeLowData.stars 625) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index625.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 625 localChecks id ordered f high


#print axioms checked625Local

end Levine.RankThreeLowCharts.Chart625
