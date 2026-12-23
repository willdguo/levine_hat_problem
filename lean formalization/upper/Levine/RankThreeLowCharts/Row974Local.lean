import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart974SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart974SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart974SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart974SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart974SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart974SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart974SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart974SharedShards.PricesGroup007
import Levine.RankThreeLowCharts.Chart974SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart974SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Chart974SharedShards.MovesGroup002
import Levine.RankThreeLowCharts.Replay0974

namespace Levine.RankThreeLowCharts.Chart974
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 974 0 = 101920 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 974 = 102494 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 43969 44256 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join pricesRange3 (SpaceCensus.CensusTable.join pricesRange4 pricesRange5))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8)) (SpaceCensus.CensusTable.join pricesRange9 (SpaceCensus.CensusTable.join pricesRange10 pricesRange11)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange12 (SpaceCensus.CensusTable.join pricesRange13 pricesRange14)) (SpaceCensus.CensusTable.join pricesRange15 (SpaceCensus.CensusTable.join pricesRange16 pricesRange17))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange18 (SpaceCensus.CensusTable.join pricesRange19 pricesRange20)) (SpaceCensus.CensusTable.join pricesRange21 (SpaceCensus.CensusTable.join pricesRange22 pricesRange23)))))

private theorem allMoves : Holds moveAndRange 101920 102494 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 movesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange4 movesRange5) (SpaceCensus.CensusTable.join movesRange6 (SpaceCensus.CensusTable.join movesRange7 movesRange8))))

private theorem localChecks (id : ℕ) (_ : address 974 id < 116067)
    (h : address 974 id < RankThreeLowData.upper 974) :
    moveTest (address 974 id) = true ∧
      let t := target (flat (address 974 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 974 id = address 974 0 + id := by simp only [address, Nat.add_zero]
  have lo : 101920 ≤ address 974 id := by rw [eq, start]; omega
  have hi : address 974 id < 102494 := by rwa [← stop]
  have paid := allMoves (address 974 id) lo hi
  change (moveTest (address 974 id) && decide
    (43969 ≤ target (flat (address 974 id)) ∧ target (flat (address 974 id)) < 44256)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked974Local : Checked (Archive.basis 3 974) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row974.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 974 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal974
    (row974.sound (by decide) tags974 terminal974 replay974) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index974.hits (RankThreeLowData.stars 974) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index974.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 974 localChecks id ordered f high


#print axioms checked974Local

end Levine.RankThreeLowCharts.Chart974
