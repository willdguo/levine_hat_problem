import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart313SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart313SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart313SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart313SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart313SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart313SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart313SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart313SharedShards.PricesGroup007
import Levine.RankThreeLowCharts.Chart313SharedShards.PricesGroup008
import Levine.RankThreeLowCharts.Chart313SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart313SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Replay0313

namespace Levine.RankThreeLowCharts.Chart313
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 313 0 = 61619 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 313 = 61942 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 20605 20928 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join pricesRange3 (SpaceCensus.CensusTable.join pricesRange4 pricesRange5))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange9 pricesRange10) (SpaceCensus.CensusTable.join pricesRange11 pricesRange12)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange13 (SpaceCensus.CensusTable.join pricesRange14 pricesRange15)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange16 pricesRange17) (SpaceCensus.CensusTable.join pricesRange18 pricesRange19))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange20 (SpaceCensus.CensusTable.join pricesRange21 pricesRange22)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange23 pricesRange24) (SpaceCensus.CensusTable.join pricesRange25 pricesRange26)))))

private theorem allMoves : Holds moveAndRange 61619 61942 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join movesRange3 (SpaceCensus.CensusTable.join movesRange4 movesRange5)))

private theorem localChecks (id : ℕ) (_ : address 313 id < 116067)
    (h : address 313 id < RankThreeLowData.upper 313) :
    moveTest (address 313 id) = true ∧
      let t := target (flat (address 313 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 313 id = address 313 0 + id := by simp only [address, Nat.add_zero]
  have lo : 61619 ≤ address 313 id := by rw [eq, start]; omega
  have hi : address 313 id < 61942 := by rwa [← stop]
  have paid := allMoves (address 313 id) lo hi
  change (moveTest (address 313 id) && decide
    (20605 ≤ target (flat (address 313 id)) ∧ target (flat (address 313 id)) < 20928)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked313Local : Checked (Archive.basis 3 313) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row313.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 313 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal313
    (row313.sound (by decide) tags313 terminal313 replay313) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index313.hits (RankThreeLowData.stars 313) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index313.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 313 localChecks id ordered f high


#print axioms checked313Local

end Levine.RankThreeLowCharts.Chart313
