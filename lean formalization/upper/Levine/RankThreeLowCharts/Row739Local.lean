import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart739SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart739SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart739SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart739SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart739SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart739SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart739SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart739SharedShards.PricesGroup007
import Levine.RankThreeLowCharts.Chart739SharedShards.PricesGroup008
import Levine.RankThreeLowCharts.Chart739SharedShards.PricesGroup009
import Levine.RankThreeLowCharts.Chart739SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart739SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Replay0739

namespace Levine.RankThreeLowCharts.Chart739
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 739 0 = 93573 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 739 = 93923 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 39371 39721 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange3 pricesRange4) (SpaceCensus.CensusTable.join pricesRange5 pricesRange6))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange7 pricesRange8) (SpaceCensus.CensusTable.join pricesRange9 pricesRange10)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange11 pricesRange12) (SpaceCensus.CensusTable.join pricesRange13 pricesRange14)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange15 (SpaceCensus.CensusTable.join pricesRange16 pricesRange17)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange18 pricesRange19) (SpaceCensus.CensusTable.join pricesRange20 pricesRange21))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange22 pricesRange23) (SpaceCensus.CensusTable.join pricesRange24 pricesRange25)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange26 pricesRange27) (SpaceCensus.CensusTable.join pricesRange28 pricesRange29)))))

private theorem allMoves : Holds moveAndRange 93573 93923 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join movesRange3 (SpaceCensus.CensusTable.join movesRange4 movesRange5)))

private theorem localChecks (id : ℕ) (_ : address 739 id < 116067)
    (h : address 739 id < RankThreeLowData.upper 739) :
    moveTest (address 739 id) = true ∧
      let t := target (flat (address 739 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 739 id = address 739 0 + id := by simp only [address, Nat.add_zero]
  have lo : 93573 ≤ address 739 id := by rw [eq, start]; omega
  have hi : address 739 id < 93923 := by rwa [← stop]
  have paid := allMoves (address 739 id) lo hi
  change (moveTest (address 739 id) && decide
    (39371 ≤ target (flat (address 739 id)) ∧ target (flat (address 739 id)) < 39721)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked739Local : Checked (Archive.basis 3 739) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row739.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 739 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal739
    (row739.sound (by decide) tags739 terminal739 replay739) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index739.hits (RankThreeLowData.stars 739) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index739.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 739 localChecks id ordered f high


#print axioms checked739Local

end Levine.RankThreeLowCharts.Chart739
