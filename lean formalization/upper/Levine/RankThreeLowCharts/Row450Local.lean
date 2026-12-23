import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart450SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart450SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart450SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart450SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart450SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart450SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart450SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart450SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart450SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart450SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart450SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart450SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart450SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart450SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart450SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart450SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart450SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart450SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart450SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart450SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart450SharedShards.Moves005
import Levine.RankThreeLowCharts.Replay0450

namespace Levine.RankThreeLowCharts.Chart450
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 450 0 = 73292 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 450 = 73646 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 27249 27426 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange3 pricesRange4) (SpaceCensus.CensusTable.join pricesRange5 pricesRange6))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange7 pricesRange8) (SpaceCensus.CensusTable.join pricesRange9 pricesRange10)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange11 pricesRange12) (SpaceCensus.CensusTable.join pricesRange13 pricesRange14))))

private theorem allMoves : Holds moveAndRange 73292 73646 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join movesRange3 (SpaceCensus.CensusTable.join movesRange4 movesRange5)))

private theorem localChecks (id : ℕ) (_ : address 450 id < 116067)
    (h : address 450 id < RankThreeLowData.upper 450) :
    moveTest (address 450 id) = true ∧
      let t := target (flat (address 450 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 450 id = address 450 0 + id := by simp only [address, Nat.add_zero]
  have lo : 73292 ≤ address 450 id := by rw [eq, start]; omega
  have hi : address 450 id < 73646 := by rwa [← stop]
  have paid := allMoves (address 450 id) lo hi
  change (moveTest (address 450 id) && decide
    (27249 ≤ target (flat (address 450 id)) ∧ target (flat (address 450 id)) < 27426)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked450Local : Checked (Archive.basis 3 450) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row450.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 450 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal450
    (row450.sound (by decide) tags450 terminal450 replay450) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index450.hits (RankThreeLowData.stars 450) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index450.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 450 localChecks id ordered f high


#print axioms checked450Local

end Levine.RankThreeLowCharts.Chart450
