import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart161SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart161SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart161SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart161SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart161SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart161SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart161SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart161SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart161SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart161SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart161SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart161SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart161SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart161SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart161SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart161SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart161SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart161SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart161SharedShards.Moves002
import Levine.RankThreeLowCharts.Replay0161

namespace Levine.RankThreeLowCharts.Chart161
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 161 0 = 40226 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 161 = 40409 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 13007 13190 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange4 pricesRange5) (SpaceCensus.CensusTable.join pricesRange6 pricesRange7))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange8 pricesRange9) (SpaceCensus.CensusTable.join pricesRange10 pricesRange11)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange12 pricesRange13) (SpaceCensus.CensusTable.join pricesRange14 pricesRange15))))

private theorem allMoves : Holds moveAndRange 40226 40409 :=
  (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2))

private theorem localChecks (id : ℕ) (_ : address 161 id < 116067)
    (h : address 161 id < RankThreeLowData.upper 161) :
    moveTest (address 161 id) = true ∧
      let t := target (flat (address 161 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 161 id = address 161 0 + id := by simp only [address, Nat.add_zero]
  have lo : 40226 ≤ address 161 id := by rw [eq, start]; omega
  have hi : address 161 id < 40409 := by rwa [← stop]
  have paid := allMoves (address 161 id) lo hi
  change (moveTest (address 161 id) && decide
    (13007 ≤ target (flat (address 161 id)) ∧ target (flat (address 161 id)) < 13190)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked161Local : Checked (Archive.basis 3 161) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row161.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 161 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal161
    (row161.sound (by decide) tags161 terminal161 replay161) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index161.hits (RankThreeLowData.stars 161) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index161.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 161 localChecks id ordered f high


#print axioms checked161Local

end Levine.RankThreeLowCharts.Chart161
