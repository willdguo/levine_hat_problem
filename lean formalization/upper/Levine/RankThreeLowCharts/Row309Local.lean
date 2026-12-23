import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart309SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart309SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart309SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart309SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart309SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart309SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart309SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart309SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart309SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart309SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart309SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart309SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart309SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart309SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart309SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart309SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart309SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart309SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart309SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart309SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart309SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart309SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart309SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart309SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart309SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart309SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart309SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart309SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart309SharedShards.Moves011
import Levine.RankThreeLowCharts.Replay0309

namespace Levine.RankThreeLowCharts.Chart309
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 309 0 = 60637 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 309 = 61399 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 20236 20435 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange4 pricesRange5) (SpaceCensus.CensusTable.join pricesRange6 pricesRange7))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange8 pricesRange9) (SpaceCensus.CensusTable.join pricesRange10 pricesRange11)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange12 pricesRange13) (SpaceCensus.CensusTable.join pricesRange14 (SpaceCensus.CensusTable.join pricesRange15 pricesRange16)))))

private theorem allMoves : Holds moveAndRange 60637 61399 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join movesRange3 (SpaceCensus.CensusTable.join movesRange4 movesRange5))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange6 (SpaceCensus.CensusTable.join movesRange7 movesRange8)) (SpaceCensus.CensusTable.join movesRange9 (SpaceCensus.CensusTable.join movesRange10 movesRange11))))

private theorem localChecks (id : ℕ) (_ : address 309 id < 116067)
    (h : address 309 id < RankThreeLowData.upper 309) :
    moveTest (address 309 id) = true ∧
      let t := target (flat (address 309 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 309 id = address 309 0 + id := by simp only [address, Nat.add_zero]
  have lo : 60637 ≤ address 309 id := by rw [eq, start]; omega
  have hi : address 309 id < 61399 := by rwa [← stop]
  have paid := allMoves (address 309 id) lo hi
  change (moveTest (address 309 id) && decide
    (20236 ≤ target (flat (address 309 id)) ∧ target (flat (address 309 id)) < 20435)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked309Local : Checked (Archive.basis 3 309) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row309.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 309 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal309
    (row309.sound (by decide) tags309 terminal309 replay309) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index309.hits (RankThreeLowData.stars 309) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index309.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 309 localChecks id ordered f high


#print axioms checked309Local

end Levine.RankThreeLowCharts.Chart309
