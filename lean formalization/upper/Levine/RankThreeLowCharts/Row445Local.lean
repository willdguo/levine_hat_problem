import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart445SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart445SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart445SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart445SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart445SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart445SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart445SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart445SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart445SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart445SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart445SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart445SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart445SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart445SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart445SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart445SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart445SharedShards.Moves004
import Levine.RankThreeLowCharts.Replay0445

namespace Levine.RankThreeLowCharts.Chart445
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 445 0 = 72979 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 445 = 73253 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 27073 27210 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join pricesRange3 (SpaceCensus.CensusTable.join pricesRange4 pricesRange5))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8)) (SpaceCensus.CensusTable.join pricesRange9 (SpaceCensus.CensusTable.join pricesRange10 pricesRange11))))

private theorem allMoves : Holds moveAndRange 72979 73253 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 (SpaceCensus.CensusTable.join movesRange3 movesRange4)))

private theorem localChecks (id : ℕ) (_ : address 445 id < 116067)
    (h : address 445 id < RankThreeLowData.upper 445) :
    moveTest (address 445 id) = true ∧
      let t := target (flat (address 445 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 445 id = address 445 0 + id := by simp only [address, Nat.add_zero]
  have lo : 72979 ≤ address 445 id := by rw [eq, start]; omega
  have hi : address 445 id < 73253 := by rwa [← stop]
  have paid := allMoves (address 445 id) lo hi
  change (moveTest (address 445 id) && decide
    (27073 ≤ target (flat (address 445 id)) ∧ target (flat (address 445 id)) < 27210)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked445Local : Checked (Archive.basis 3 445) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row445.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 445 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal445
    (row445.sound (by decide) tags445 terminal445 replay445) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index445.hits (RankThreeLowData.stars 445) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index445.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 445 localChecks id ordered f high


#print axioms checked445Local

end Levine.RankThreeLowCharts.Chart445
