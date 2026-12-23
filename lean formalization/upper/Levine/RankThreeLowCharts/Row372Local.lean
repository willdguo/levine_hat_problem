import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart372SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart372SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart372SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart372SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart372SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart372SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart372SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart372SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart372SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Chart372SharedShards.MovesGroup002
import Levine.RankThreeLowCharts.Chart372SharedShards.MovesGroup003
import Levine.RankThreeLowCharts.Replay0372

namespace Levine.RankThreeLowCharts.Chart372
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 372 0 = 64367 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 372 = 65363 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 22338 22587 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 (SpaceCensus.CensusTable.join pricesRange3 pricesRange4))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange5 pricesRange6) (SpaceCensus.CensusTable.join pricesRange7 (SpaceCensus.CensusTable.join pricesRange8 pricesRange9)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange10 pricesRange11) (SpaceCensus.CensusTable.join pricesRange12 (SpaceCensus.CensusTable.join pricesRange13 pricesRange14))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange15 (SpaceCensus.CensusTable.join pricesRange16 pricesRange17)) (SpaceCensus.CensusTable.join pricesRange18 (SpaceCensus.CensusTable.join pricesRange19 pricesRange20)))))

private theorem allMoves : Holds moveAndRange 64367 65363 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 movesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange4 movesRange5) (SpaceCensus.CensusTable.join movesRange6 movesRange7))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange8 movesRange9) (SpaceCensus.CensusTable.join movesRange10 movesRange11)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange12 movesRange13) (SpaceCensus.CensusTable.join movesRange14 movesRange15))))

private theorem localChecks (id : ℕ) (_ : address 372 id < 116067)
    (h : address 372 id < RankThreeLowData.upper 372) :
    moveTest (address 372 id) = true ∧
      let t := target (flat (address 372 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 372 id = address 372 0 + id := by simp only [address, Nat.add_zero]
  have lo : 64367 ≤ address 372 id := by rw [eq, start]; omega
  have hi : address 372 id < 65363 := by rwa [← stop]
  have paid := allMoves (address 372 id) lo hi
  change (moveTest (address 372 id) && decide
    (22338 ≤ target (flat (address 372 id)) ∧ target (flat (address 372 id)) < 22587)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked372Local : Checked (Archive.basis 3 372) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row372.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 372 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal372
    (row372.sound (by decide) tags372 terminal372 replay372) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index372.hits (RankThreeLowData.stars 372) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index372.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 372 localChecks id ordered f high


#print axioms checked372Local

end Levine.RankThreeLowCharts.Chart372
