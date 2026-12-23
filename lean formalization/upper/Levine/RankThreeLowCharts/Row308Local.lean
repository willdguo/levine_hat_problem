import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart308SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart308SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart308SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart308SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart308SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart308SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart308SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart308SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart308SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart308SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart308SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart308SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart308SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart308SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart308SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart308SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart308SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart308SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart308SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart308SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart308SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart308SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart308SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart308SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart308SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart308SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart308SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart308SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart308SharedShards.Moves009
import Levine.RankThreeLowCharts.Replay0308

namespace Levine.RankThreeLowCharts.Chart308
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 308 0 = 60051 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 308 = 60637 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 20013 20236 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange4 pricesRange5) (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange9 pricesRange10) (SpaceCensus.CensusTable.join pricesRange11 (SpaceCensus.CensusTable.join pricesRange12 pricesRange13))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange14 pricesRange15) (SpaceCensus.CensusTable.join pricesRange16 (SpaceCensus.CensusTable.join pricesRange17 pricesRange18)))))

private theorem allMoves : Holds moveAndRange 60051 60637 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 (SpaceCensus.CensusTable.join movesRange3 movesRange4))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange5 movesRange6) (SpaceCensus.CensusTable.join movesRange7 (SpaceCensus.CensusTable.join movesRange8 movesRange9))))

private theorem localChecks (id : ℕ) (_ : address 308 id < 116067)
    (h : address 308 id < RankThreeLowData.upper 308) :
    moveTest (address 308 id) = true ∧
      let t := target (flat (address 308 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 308 id = address 308 0 + id := by simp only [address, Nat.add_zero]
  have lo : 60051 ≤ address 308 id := by rw [eq, start]; omega
  have hi : address 308 id < 60637 := by rwa [← stop]
  have paid := allMoves (address 308 id) lo hi
  change (moveTest (address 308 id) && decide
    (20013 ≤ target (flat (address 308 id)) ∧ target (flat (address 308 id)) < 20236)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked308Local : Checked (Archive.basis 3 308) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row308.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 308 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal308
    (row308.sound (by decide) tags308 terminal308 replay308) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index308.hits (RankThreeLowData.stars 308) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index308.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 308 localChecks id ordered f high


#print axioms checked308Local

end Levine.RankThreeLowCharts.Chart308
