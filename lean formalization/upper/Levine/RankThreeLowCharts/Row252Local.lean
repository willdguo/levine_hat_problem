import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart252SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart252SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart252SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart252SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart252SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart252SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart252SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart252SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart252SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart252SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart252SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart252SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart252SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart252SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart252SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart252SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart252SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart252SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart252SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart252SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart252SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart252SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart252SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart252SharedShards.Moves006
import Levine.RankThreeLowCharts.Replay0252

namespace Levine.RankThreeLowCharts.Chart252
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 252 0 = 50442 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 252 = 50838 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 17144 17342 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange4 pricesRange5) (SpaceCensus.CensusTable.join pricesRange6 pricesRange7))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange8 pricesRange9) (SpaceCensus.CensusTable.join pricesRange10 pricesRange11)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange12 pricesRange13) (SpaceCensus.CensusTable.join pricesRange14 (SpaceCensus.CensusTable.join pricesRange15 pricesRange16)))))

private theorem allMoves : Holds moveAndRange 50442 50838 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange3 movesRange4) (SpaceCensus.CensusTable.join movesRange5 movesRange6)))

private theorem localChecks (id : ℕ) (_ : address 252 id < 116067)
    (h : address 252 id < RankThreeLowData.upper 252) :
    moveTest (address 252 id) = true ∧
      let t := target (flat (address 252 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 252 id = address 252 0 + id := by simp only [address, Nat.add_zero]
  have lo : 50442 ≤ address 252 id := by rw [eq, start]; omega
  have hi : address 252 id < 50838 := by rwa [← stop]
  have paid := allMoves (address 252 id) lo hi
  change (moveTest (address 252 id) && decide
    (17144 ≤ target (flat (address 252 id)) ∧ target (flat (address 252 id)) < 17342)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked252Local : Checked (Archive.basis 3 252) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row252.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 252 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal252
    (row252.sound (by decide) tags252 terminal252 replay252) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index252.hits (RankThreeLowData.stars 252) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index252.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 252 localChecks id ordered f high


#print axioms checked252Local

end Levine.RankThreeLowCharts.Chart252
