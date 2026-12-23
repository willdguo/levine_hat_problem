import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart633SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart633SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart633SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart633SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart633SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart633SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart633SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart633SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart633SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart633SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart633SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart633SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart633SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart633SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart633SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart633SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart633SharedShards.Moves004
import Levine.RankThreeLowCharts.Replay0633

namespace Levine.RankThreeLowCharts.Chart633
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 633 0 = 88331 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 633 = 88591 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 35935 36071 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join pricesRange3 (SpaceCensus.CensusTable.join pricesRange4 pricesRange5))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8)) (SpaceCensus.CensusTable.join pricesRange9 (SpaceCensus.CensusTable.join pricesRange10 pricesRange11))))

private theorem allMoves : Holds moveAndRange 88331 88591 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 (SpaceCensus.CensusTable.join movesRange3 movesRange4)))

private theorem localChecks (id : ℕ) (_ : address 633 id < 116067)
    (h : address 633 id < RankThreeLowData.upper 633) :
    moveTest (address 633 id) = true ∧
      let t := target (flat (address 633 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 633 id = address 633 0 + id := by simp only [address, Nat.add_zero]
  have lo : 88331 ≤ address 633 id := by rw [eq, start]; omega
  have hi : address 633 id < 88591 := by rwa [← stop]
  have paid := allMoves (address 633 id) lo hi
  change (moveTest (address 633 id) && decide
    (35935 ≤ target (flat (address 633 id)) ∧ target (flat (address 633 id)) < 36071)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked633Local : Checked (Archive.basis 3 633) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row633.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 633 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal633
    (row633.sound (by decide) tags633 terminal633 replay633) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index633.hits (RankThreeLowData.stars 633) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index633.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 633 localChecks id ordered f high


#print axioms checked633Local

end Levine.RankThreeLowCharts.Chart633
