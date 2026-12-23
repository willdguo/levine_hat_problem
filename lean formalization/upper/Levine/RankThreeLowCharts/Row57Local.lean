import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart57SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart57SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart57SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart57SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart57SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart57SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart57SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart57SharedShards.PricesGroup007
import Levine.RankThreeLowCharts.Chart57SharedShards.PricesGroup008
import Levine.RankThreeLowCharts.Chart57SharedShards.PricesGroup009
import Levine.RankThreeLowCharts.Chart57SharedShards.PricesGroup010
import Levine.RankThreeLowCharts.Chart57SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart57SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Chart57SharedShards.MovesGroup002
import Levine.RankThreeLowCharts.Replay0057

namespace Levine.RankThreeLowCharts.Chart57
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 57 0 = 25991 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 57 = 26749 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 5728 6107 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange4 pricesRange5) (SpaceCensus.CensusTable.join pricesRange6 pricesRange7))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange8 pricesRange9) (SpaceCensus.CensusTable.join pricesRange10 pricesRange11)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange12 pricesRange13) (SpaceCensus.CensusTable.join pricesRange14 pricesRange15)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange16 pricesRange17) (SpaceCensus.CensusTable.join pricesRange18 pricesRange19)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange20 pricesRange21) (SpaceCensus.CensusTable.join pricesRange22 pricesRange23))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange24 pricesRange25) (SpaceCensus.CensusTable.join pricesRange26 pricesRange27)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange28 pricesRange29) (SpaceCensus.CensusTable.join pricesRange30 pricesRange31)))))

private theorem allMoves : Holds moveAndRange 25991 26749 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join movesRange3 (SpaceCensus.CensusTable.join movesRange4 movesRange5))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange6 (SpaceCensus.CensusTable.join movesRange7 movesRange8)) (SpaceCensus.CensusTable.join movesRange9 (SpaceCensus.CensusTable.join movesRange10 movesRange11))))

private theorem localChecks (id : ℕ) (_ : address 57 id < 116067)
    (h : address 57 id < RankThreeLowData.upper 57) :
    moveTest (address 57 id) = true ∧
      let t := target (flat (address 57 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 57 id = address 57 0 + id := by simp only [address, Nat.add_zero]
  have lo : 25991 ≤ address 57 id := by rw [eq, start]; omega
  have hi : address 57 id < 26749 := by rwa [← stop]
  have paid := allMoves (address 57 id) lo hi
  change (moveTest (address 57 id) && decide
    (5728 ≤ target (flat (address 57 id)) ∧ target (flat (address 57 id)) < 6107)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked57Local : Checked (Archive.basis 3 57) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row57.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 57 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal57
    (row57.sound (by decide) tags57 terminal57 replay57) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index57.hits (RankThreeLowData.stars 57) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index57.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 57 localChecks id ordered f high


#print axioms checked57Local

end Levine.RankThreeLowCharts.Chart57
