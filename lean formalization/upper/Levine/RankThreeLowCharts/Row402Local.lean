import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart402SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart402SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart402SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart402SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart402SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart402SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart402SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart402SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart402SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart402SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart402SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart402SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart402SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart402SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart402SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart402SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart402SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart402SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart402SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart402SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart402SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart402SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart402SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart402SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart402SharedShards.Moves006
import Levine.RankThreeLowCharts.Replay0402

namespace Levine.RankThreeLowCharts.Chart402
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 402 0 = 66726 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 402 = 67144 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 23510 23719 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange4 pricesRange5) (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange9 pricesRange10) (SpaceCensus.CensusTable.join pricesRange11 pricesRange12)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange13 pricesRange14) (SpaceCensus.CensusTable.join pricesRange15 (SpaceCensus.CensusTable.join pricesRange16 pricesRange17)))))

private theorem allMoves : Holds moveAndRange 66726 67144 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange3 movesRange4) (SpaceCensus.CensusTable.join movesRange5 movesRange6)))

private theorem localChecks (id : ℕ) (_ : address 402 id < 116067)
    (h : address 402 id < RankThreeLowData.upper 402) :
    moveTest (address 402 id) = true ∧
      let t := target (flat (address 402 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 402 id = address 402 0 + id := by simp only [address, Nat.add_zero]
  have lo : 66726 ≤ address 402 id := by rw [eq, start]; omega
  have hi : address 402 id < 67144 := by rwa [← stop]
  have paid := allMoves (address 402 id) lo hi
  change (moveTest (address 402 id) && decide
    (23510 ≤ target (flat (address 402 id)) ∧ target (flat (address 402 id)) < 23719)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked402Local : Checked (Archive.basis 3 402) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row402.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 402 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal402
    (row402.sound (by decide) tags402 terminal402 replay402) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index402.hits (RankThreeLowData.stars 402) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index402.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 402 localChecks id ordered f high


#print axioms checked402Local

end Levine.RankThreeLowCharts.Chart402
