import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart197SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart197SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart197SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart197SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart197SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart197SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart197SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart197SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart197SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Chart197SharedShards.MovesGroup002
import Levine.RankThreeLowCharts.Chart197SharedShards.MovesGroup003
import Levine.RankThreeLowCharts.Replay0197

namespace Levine.RankThreeLowCharts.Chart197
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 197 0 = 44385 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 197 = 45193 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 16300 16517 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange4 pricesRange5) (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange9 pricesRange10) (SpaceCensus.CensusTable.join pricesRange11 (SpaceCensus.CensusTable.join pricesRange12 pricesRange13))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange14 pricesRange15) (SpaceCensus.CensusTable.join pricesRange16 (SpaceCensus.CensusTable.join pricesRange17 pricesRange18)))))

private theorem allMoves : Holds moveAndRange 44385 45193 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join movesRange3 (SpaceCensus.CensusTable.join movesRange4 movesRange5))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange6 (SpaceCensus.CensusTable.join movesRange7 movesRange8)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange9 movesRange10) (SpaceCensus.CensusTable.join movesRange11 movesRange12))))

private theorem localChecks (id : ℕ) (_ : address 197 id < 116067)
    (h : address 197 id < RankThreeLowData.upper 197) :
    moveTest (address 197 id) = true ∧
      let t := target (flat (address 197 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 197 id = address 197 0 + id := by simp only [address, Nat.add_zero]
  have lo : 44385 ≤ address 197 id := by rw [eq, start]; omega
  have hi : address 197 id < 45193 := by rwa [← stop]
  have paid := allMoves (address 197 id) lo hi
  change (moveTest (address 197 id) && decide
    (16300 ≤ target (flat (address 197 id)) ∧ target (flat (address 197 id)) < 16517)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked197Local : Checked (Archive.basis 3 197) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row197.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 197 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal197
    (row197.sound (by decide) tags197 terminal197 replay197) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index197.hits (RankThreeLowData.stars 197) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index197.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 197 localChecks id ordered f high


#print axioms checked197Local

end Levine.RankThreeLowCharts.Chart197
