import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart140SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart140SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart140SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart140SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart140SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart140SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart140SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart140SharedShards.PricesGroup007
import Levine.RankThreeLowCharts.Chart140SharedShards.PricesGroup008
import Levine.RankThreeLowCharts.Chart140SharedShards.PricesGroup009
import Levine.RankThreeLowCharts.Chart140SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart140SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Replay0140

namespace Levine.RankThreeLowCharts.Chart140
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 140 0 = 39078 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 140 = 39411 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 12020 12353 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange3 pricesRange4) (SpaceCensus.CensusTable.join pricesRange5 pricesRange6))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange7 (SpaceCensus.CensusTable.join pricesRange8 pricesRange9)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange10 pricesRange11) (SpaceCensus.CensusTable.join pricesRange12 pricesRange13)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange14 (SpaceCensus.CensusTable.join pricesRange15 pricesRange16)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange17 pricesRange18) (SpaceCensus.CensusTable.join pricesRange19 pricesRange20))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange21 (SpaceCensus.CensusTable.join pricesRange22 pricesRange23)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange24 pricesRange25) (SpaceCensus.CensusTable.join pricesRange26 pricesRange27)))))

private theorem allMoves : Holds moveAndRange 39078 39411 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join movesRange3 (SpaceCensus.CensusTable.join movesRange4 movesRange5)))

private theorem localChecks (id : ℕ) (_ : address 140 id < 116067)
    (h : address 140 id < RankThreeLowData.upper 140) :
    moveTest (address 140 id) = true ∧
      let t := target (flat (address 140 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 140 id = address 140 0 + id := by simp only [address, Nat.add_zero]
  have lo : 39078 ≤ address 140 id := by rw [eq, start]; omega
  have hi : address 140 id < 39411 := by rwa [← stop]
  have paid := allMoves (address 140 id) lo hi
  change (moveTest (address 140 id) && decide
    (12020 ≤ target (flat (address 140 id)) ∧ target (flat (address 140 id)) < 12353)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked140Local : Checked (Archive.basis 3 140) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row140.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 140 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal140
    (row140.sound (by decide) tags140 terminal140 replay140) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index140.hits (RankThreeLowData.stars 140) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index140.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 140 localChecks id ordered f high


#print axioms checked140Local

end Levine.RankThreeLowCharts.Chart140
