import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart473SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart473SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart473SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart473SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart473SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart473SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart473SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart473SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart473SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart473SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart473SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart473SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart473SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart473SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart473SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart473SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart473SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart473SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart473SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart473SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart473SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart473SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart473SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart473SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart473SharedShards.Moves006
import Levine.RankThreeLowCharts.Replay0473

namespace Levine.RankThreeLowCharts.Chart473
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 473 0 = 76124 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 473 = 76524 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 28855 29060 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange4 pricesRange5) (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange9 pricesRange10) (SpaceCensus.CensusTable.join pricesRange11 pricesRange12)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange13 pricesRange14) (SpaceCensus.CensusTable.join pricesRange15 (SpaceCensus.CensusTable.join pricesRange16 pricesRange17)))))

private theorem allMoves : Holds moveAndRange 76124 76524 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange3 movesRange4) (SpaceCensus.CensusTable.join movesRange5 movesRange6)))

private theorem localChecks (id : ℕ) (_ : address 473 id < 116067)
    (h : address 473 id < RankThreeLowData.upper 473) :
    moveTest (address 473 id) = true ∧
      let t := target (flat (address 473 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 473 id = address 473 0 + id := by simp only [address, Nat.add_zero]
  have lo : 76124 ≤ address 473 id := by rw [eq, start]; omega
  have hi : address 473 id < 76524 := by rwa [← stop]
  have paid := allMoves (address 473 id) lo hi
  change (moveTest (address 473 id) && decide
    (28855 ≤ target (flat (address 473 id)) ∧ target (flat (address 473 id)) < 29060)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked473Local : Checked (Archive.basis 3 473) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row473.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 473 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal473
    (row473.sound (by decide) tags473 terminal473 replay473) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index473.hits (RankThreeLowData.stars 473) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index473.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 473 localChecks id ordered f high


#print axioms checked473Local

end Levine.RankThreeLowCharts.Chart473
