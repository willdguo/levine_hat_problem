import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart260SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart260SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart260SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart260SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart260SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart260SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart260SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart260SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart260SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart260SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart260SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart260SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart260SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart260SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart260SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart260SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart260SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart260SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart260SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart260SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart260SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart260SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart260SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart260SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart260SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart260SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart260SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart260SharedShards.Moves009
import Levine.RankThreeLowCharts.Replay0260

namespace Levine.RankThreeLowCharts.Chart260
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 260 0 = 51328 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 260 = 51918 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 17579 17787 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange4 pricesRange5) (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange9 pricesRange10) (SpaceCensus.CensusTable.join pricesRange11 pricesRange12)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange13 pricesRange14) (SpaceCensus.CensusTable.join pricesRange15 (SpaceCensus.CensusTable.join pricesRange16 pricesRange17)))))

private theorem allMoves : Holds moveAndRange 51328 51918 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 (SpaceCensus.CensusTable.join movesRange3 movesRange4))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange5 movesRange6) (SpaceCensus.CensusTable.join movesRange7 (SpaceCensus.CensusTable.join movesRange8 movesRange9))))

private theorem localChecks (id : ℕ) (_ : address 260 id < 116067)
    (h : address 260 id < RankThreeLowData.upper 260) :
    moveTest (address 260 id) = true ∧
      let t := target (flat (address 260 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 260 id = address 260 0 + id := by simp only [address, Nat.add_zero]
  have lo : 51328 ≤ address 260 id := by rw [eq, start]; omega
  have hi : address 260 id < 51918 := by rwa [← stop]
  have paid := allMoves (address 260 id) lo hi
  change (moveTest (address 260 id) && decide
    (17579 ≤ target (flat (address 260 id)) ∧ target (flat (address 260 id)) < 17787)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked260Local : Checked (Archive.basis 3 260) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row260.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 260 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal260
    (row260.sound (by decide) tags260 terminal260 replay260) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index260.hits (RankThreeLowData.stars 260) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index260.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 260 localChecks id ordered f high


#print axioms checked260Local

end Levine.RankThreeLowCharts.Chart260
