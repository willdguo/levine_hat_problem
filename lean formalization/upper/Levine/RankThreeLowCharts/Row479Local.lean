import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart479SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart479SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart479SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart479SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart479SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart479SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart479SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart479SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart479SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart479SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart479SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart479SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart479SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart479SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart479SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart479SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart479SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart479SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart479SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart479SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart479SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart479SharedShards.Moves005
import Levine.RankThreeLowCharts.Replay0479

namespace Levine.RankThreeLowCharts.Chart479
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 479 0 = 76817 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 479 = 77185 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 29239 29423 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange4 pricesRange5) (SpaceCensus.CensusTable.join pricesRange6 pricesRange7))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange8 pricesRange9) (SpaceCensus.CensusTable.join pricesRange10 pricesRange11)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange12 pricesRange13) (SpaceCensus.CensusTable.join pricesRange14 pricesRange15))))

private theorem allMoves : Holds moveAndRange 76817 77185 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join movesRange3 (SpaceCensus.CensusTable.join movesRange4 movesRange5)))

private theorem localChecks (id : ℕ) (_ : address 479 id < 116067)
    (h : address 479 id < RankThreeLowData.upper 479) :
    moveTest (address 479 id) = true ∧
      let t := target (flat (address 479 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 479 id = address 479 0 + id := by simp only [address, Nat.add_zero]
  have lo : 76817 ≤ address 479 id := by rw [eq, start]; omega
  have hi : address 479 id < 77185 := by rwa [← stop]
  have paid := allMoves (address 479 id) lo hi
  change (moveTest (address 479 id) && decide
    (29239 ≤ target (flat (address 479 id)) ∧ target (flat (address 479 id)) < 29423)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked479Local : Checked (Archive.basis 3 479) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row479.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 479 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal479
    (row479.sound (by decide) tags479 terminal479 replay479) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index479.hits (RankThreeLowData.stars 479) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index479.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 479 localChecks id ordered f high


#print axioms checked479Local

end Levine.RankThreeLowCharts.Chart479
