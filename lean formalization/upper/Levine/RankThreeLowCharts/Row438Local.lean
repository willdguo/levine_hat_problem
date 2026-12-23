import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart438SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart438SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart438SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart438SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart438SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart438SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart438SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart438SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart438SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart438SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart438SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart438SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart438SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart438SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart438SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart438SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart438SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart438SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart438SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart438SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart438SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart438SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart438SharedShards.Moves003
import Levine.RankThreeLowCharts.Replay0438

namespace Levine.RankThreeLowCharts.Chart438
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 438 0 = 71686 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 438 = 71906 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 26341 26561 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange4 pricesRange5) (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange9 pricesRange10) (SpaceCensus.CensusTable.join pricesRange11 (SpaceCensus.CensusTable.join pricesRange12 pricesRange13))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange14 pricesRange15) (SpaceCensus.CensusTable.join pricesRange16 (SpaceCensus.CensusTable.join pricesRange17 pricesRange18)))))

private theorem allMoves : Holds moveAndRange 71686 71906 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 movesRange3))

private theorem localChecks (id : ℕ) (_ : address 438 id < 116067)
    (h : address 438 id < RankThreeLowData.upper 438) :
    moveTest (address 438 id) = true ∧
      let t := target (flat (address 438 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 438 id = address 438 0 + id := by simp only [address, Nat.add_zero]
  have lo : 71686 ≤ address 438 id := by rw [eq, start]; omega
  have hi : address 438 id < 71906 := by rwa [← stop]
  have paid := allMoves (address 438 id) lo hi
  change (moveTest (address 438 id) && decide
    (26341 ≤ target (flat (address 438 id)) ∧ target (flat (address 438 id)) < 26561)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked438Local : Checked (Archive.basis 3 438) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row438.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 438 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal438
    (row438.sound (by decide) tags438 terminal438 replay438) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index438.hits (RankThreeLowData.stars 438) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index438.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 438 localChecks id ordered f high


#print axioms checked438Local

end Levine.RankThreeLowCharts.Chart438
