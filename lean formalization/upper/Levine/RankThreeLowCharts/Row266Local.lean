import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart266SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart266SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart266SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart266SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart266SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart266SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart266SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart266SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart266SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart266SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart266SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart266SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart266SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart266SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart266SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart266SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart266SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart266SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart266SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart266SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart266SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart266SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart266SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart266SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart266SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart266SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart266SharedShards.Moves007
import Levine.RankThreeLowCharts.Replay0266

namespace Levine.RankThreeLowCharts.Chart266
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 266 0 = 55719 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 266 = 56171 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 18315 18541 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange4 pricesRange5) (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange9 pricesRange10) (SpaceCensus.CensusTable.join pricesRange11 (SpaceCensus.CensusTable.join pricesRange12 pricesRange13))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange14 pricesRange15) (SpaceCensus.CensusTable.join pricesRange16 (SpaceCensus.CensusTable.join pricesRange17 pricesRange18)))))

private theorem allMoves : Holds moveAndRange 55719 56171 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 movesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange4 movesRange5) (SpaceCensus.CensusTable.join movesRange6 movesRange7)))

private theorem localChecks (id : ℕ) (_ : address 266 id < 116067)
    (h : address 266 id < RankThreeLowData.upper 266) :
    moveTest (address 266 id) = true ∧
      let t := target (flat (address 266 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 266 id = address 266 0 + id := by simp only [address, Nat.add_zero]
  have lo : 55719 ≤ address 266 id := by rw [eq, start]; omega
  have hi : address 266 id < 56171 := by rwa [← stop]
  have paid := allMoves (address 266 id) lo hi
  change (moveTest (address 266 id) && decide
    (18315 ≤ target (flat (address 266 id)) ∧ target (flat (address 266 id)) < 18541)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked266Local : Checked (Archive.basis 3 266) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row266.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 266 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal266
    (row266.sound (by decide) tags266 terminal266 replay266) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index266.hits (RankThreeLowData.stars 266) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index266.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 266 localChecks id ordered f high


#print axioms checked266Local

end Levine.RankThreeLowCharts.Chart266
