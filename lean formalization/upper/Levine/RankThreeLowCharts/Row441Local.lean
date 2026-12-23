import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart441SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart441SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart441SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart441SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart441SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart441SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart441SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart441SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart441SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart441SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart441SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart441SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart441SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart441SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart441SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart441SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart441SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart441SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart441SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart441SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart441SharedShards.Moves008
import Levine.RankThreeLowCharts.Replay0441

namespace Levine.RankThreeLowCharts.Chart441
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 441 0 = 72375 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 441 = 72939 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 26910 27053 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join pricesRange3 (SpaceCensus.CensusTable.join pricesRange4 pricesRange5))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8)) (SpaceCensus.CensusTable.join pricesRange9 (SpaceCensus.CensusTable.join pricesRange10 pricesRange11))))

private theorem allMoves : Holds moveAndRange 72375 72939 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 movesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange4 movesRange5) (SpaceCensus.CensusTable.join movesRange6 (SpaceCensus.CensusTable.join movesRange7 movesRange8))))

private theorem localChecks (id : ℕ) (_ : address 441 id < 116067)
    (h : address 441 id < RankThreeLowData.upper 441) :
    moveTest (address 441 id) = true ∧
      let t := target (flat (address 441 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 441 id = address 441 0 + id := by simp only [address, Nat.add_zero]
  have lo : 72375 ≤ address 441 id := by rw [eq, start]; omega
  have hi : address 441 id < 72939 := by rwa [← stop]
  have paid := allMoves (address 441 id) lo hi
  change (moveTest (address 441 id) && decide
    (26910 ≤ target (flat (address 441 id)) ∧ target (flat (address 441 id)) < 27053)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked441Local : Checked (Archive.basis 3 441) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row441.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 441 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal441
    (row441.sound (by decide) tags441 terminal441 replay441) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index441.hits (RankThreeLowData.stars 441) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index441.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 441 localChecks id ordered f high


#print axioms checked441Local

end Levine.RankThreeLowCharts.Chart441
