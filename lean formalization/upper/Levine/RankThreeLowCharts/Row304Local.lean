import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart304SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart304SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart304SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart304SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart304SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart304SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart304SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart304SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart304SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart304SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart304SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart304SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart304SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart304SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart304SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart304SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart304SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart304SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart304SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart304SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart304SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart304SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart304SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart304SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart304SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart304SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart304SharedShards.Moves005
import Levine.RankThreeLowCharts.Replay0304

namespace Levine.RankThreeLowCharts.Chart304
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 304 0 = 58930 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 304 = 59303 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 19299 19549 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 (SpaceCensus.CensusTable.join pricesRange3 pricesRange4))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange5 pricesRange6) (SpaceCensus.CensusTable.join pricesRange7 (SpaceCensus.CensusTable.join pricesRange8 pricesRange9)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange10 pricesRange11) (SpaceCensus.CensusTable.join pricesRange12 (SpaceCensus.CensusTable.join pricesRange13 pricesRange14))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange15 (SpaceCensus.CensusTable.join pricesRange16 pricesRange17)) (SpaceCensus.CensusTable.join pricesRange18 (SpaceCensus.CensusTable.join pricesRange19 pricesRange20)))))

private theorem allMoves : Holds moveAndRange 58930 59303 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join movesRange3 (SpaceCensus.CensusTable.join movesRange4 movesRange5)))

private theorem localChecks (id : ℕ) (_ : address 304 id < 116067)
    (h : address 304 id < RankThreeLowData.upper 304) :
    moveTest (address 304 id) = true ∧
      let t := target (flat (address 304 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 304 id = address 304 0 + id := by simp only [address, Nat.add_zero]
  have lo : 58930 ≤ address 304 id := by rw [eq, start]; omega
  have hi : address 304 id < 59303 := by rwa [← stop]
  have paid := allMoves (address 304 id) lo hi
  change (moveTest (address 304 id) && decide
    (19299 ≤ target (flat (address 304 id)) ∧ target (flat (address 304 id)) < 19549)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked304Local : Checked (Archive.basis 3 304) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row304.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 304 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal304
    (row304.sound (by decide) tags304 terminal304 replay304) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index304.hits (RankThreeLowData.stars 304) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index304.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 304 localChecks id ordered f high


#print axioms checked304Local

end Levine.RankThreeLowCharts.Chart304
