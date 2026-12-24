import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart23SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart23SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart23SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart23SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart23SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart23SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart23SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart23SharedShards.PricesGroup007
import Levine.RankThreeLowCharts.Chart23SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart23SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Chart23SharedShards.MovesGroup002
import Levine.RankThreeLowCharts.Chart23SharedShards.MovesGroup003
import Levine.RankThreeLowCharts.Chart23SharedShards.MovesGroup004
import Levine.RankThreeLowCharts.Chart23SharedShards.MovesGroup005
import Levine.RankThreeLowCharts.Chart23SharedShards.MovesGroup006
import Levine.RankThreeLowCharts.Replay0023

namespace Levine.RankThreeLowCharts.Chart23
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 23 0 = 14792 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 23 = 16474 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 2282 2560 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join pricesRange3 (SpaceCensus.CensusTable.join pricesRange4 pricesRange5))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8)) (SpaceCensus.CensusTable.join pricesRange9 (SpaceCensus.CensusTable.join pricesRange10 pricesRange11)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange12 (SpaceCensus.CensusTable.join pricesRange13 pricesRange14)) (SpaceCensus.CensusTable.join pricesRange15 (SpaceCensus.CensusTable.join pricesRange16 pricesRange17))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange18 (SpaceCensus.CensusTable.join pricesRange19 pricesRange20)) (SpaceCensus.CensusTable.join pricesRange21 (SpaceCensus.CensusTable.join pricesRange22 pricesRange23)))))

private theorem allMoves : Holds moveAndRange 14792 16474 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join movesRange3 (SpaceCensus.CensusTable.join movesRange4 movesRange5))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange6 (SpaceCensus.CensusTable.join movesRange7 movesRange8)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange9 movesRange10) (SpaceCensus.CensusTable.join movesRange11 movesRange12)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange13 (SpaceCensus.CensusTable.join movesRange14 movesRange15)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange16 movesRange17) (SpaceCensus.CensusTable.join movesRange18 movesRange19))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange20 (SpaceCensus.CensusTable.join movesRange21 movesRange22)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange23 movesRange24) (SpaceCensus.CensusTable.join movesRange25 movesRange26)))))

private theorem localChecks (id : ℕ) (_ : address 23 id < 116067)
    (h : address 23 id < RankThreeLowData.upper 23) :
    moveTest (address 23 id) = true ∧
      let t := target (flat (address 23 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 23 id = address 23 0 + id := by simp only [address, Nat.add_zero]
  have lo : 14792 ≤ address 23 id := by rw [eq, start]; omega
  have hi : address 23 id < 16474 := by rwa [← stop]
  have paid := allMoves (address 23 id) lo hi
  change (moveTest (address 23 id) && decide
    (2282 ≤ target (flat (address 23 id)) ∧ target (flat (address 23 id)) < 2560)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked23Local : Checked (Archive.basis 3 23) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row23.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 23 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal23
    (row23.sound (by decide) tags23 terminal23 replay23) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index23.hits (RankThreeLowData.stars 23) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index23.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 23 localChecks id ordered f high


#print axioms checked23Local

end Levine.RankThreeLowCharts.Chart23
