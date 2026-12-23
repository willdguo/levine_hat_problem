import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart16SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart16SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart16SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart16SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart16SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart16SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart16SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart16SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart16SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart16SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart16SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart16SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart16SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart16SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart16SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart16SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart16SharedShards.Moves005
import Levine.RankThreeLowCharts.Replay0016

namespace Levine.RankThreeLowCharts.Chart16
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 16 0 = 13592 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 16 = 13962 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 2014 2136 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 (SpaceCensus.CensusTable.join pricesRange3 pricesRange4))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange5 (SpaceCensus.CensusTable.join pricesRange6 pricesRange7)) (SpaceCensus.CensusTable.join pricesRange8 (SpaceCensus.CensusTable.join pricesRange9 pricesRange10))))

private theorem allMoves : Holds moveAndRange 13592 13962 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join movesRange3 (SpaceCensus.CensusTable.join movesRange4 movesRange5)))

private theorem localChecks (id : ℕ) (_ : address 16 id < 116067)
    (h : address 16 id < RankThreeLowData.upper 16) :
    moveTest (address 16 id) = true ∧
      let t := target (flat (address 16 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 16 id = address 16 0 + id := by simp only [address, Nat.add_zero]
  have lo : 13592 ≤ address 16 id := by rw [eq, start]; omega
  have hi : address 16 id < 13962 := by rwa [← stop]
  have paid := allMoves (address 16 id) lo hi
  change (moveTest (address 16 id) && decide
    (2014 ≤ target (flat (address 16 id)) ∧ target (flat (address 16 id)) < 2136)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked16Local : Checked (Archive.basis 3 16) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row16.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 16 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal16
    (row16.sound (by decide) tags16 terminal16 replay16) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index16.hits (RankThreeLowData.stars 16) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index16.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 16 localChecks id ordered f high


#print axioms checked16Local

end Levine.RankThreeLowCharts.Chart16
