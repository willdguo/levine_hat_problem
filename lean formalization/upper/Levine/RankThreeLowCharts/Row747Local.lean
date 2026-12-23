import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart747SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart747SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart747SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart747SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart747SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart747SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart747SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart747SharedShards.PricesGroup007
import Levine.RankThreeLowCharts.Chart747SharedShards.PricesGroup008
import Levine.RankThreeLowCharts.Chart747SharedShards.PricesGroup009
import Levine.RankThreeLowCharts.Chart747SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart747SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Replay0747

namespace Levine.RankThreeLowCharts.Chart747
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 747 0 = 93923 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 747 = 94263 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 39721 40061 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange3 pricesRange4) (SpaceCensus.CensusTable.join pricesRange5 pricesRange6))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange7 (SpaceCensus.CensusTable.join pricesRange8 pricesRange9)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange10 pricesRange11) (SpaceCensus.CensusTable.join pricesRange12 pricesRange13)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange14 (SpaceCensus.CensusTable.join pricesRange15 pricesRange16)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange17 pricesRange18) (SpaceCensus.CensusTable.join pricesRange19 pricesRange20))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange21 pricesRange22) (SpaceCensus.CensusTable.join pricesRange23 pricesRange24)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange25 pricesRange26) (SpaceCensus.CensusTable.join pricesRange27 pricesRange28)))))

private theorem allMoves : Holds moveAndRange 93923 94263 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join movesRange3 (SpaceCensus.CensusTable.join movesRange4 movesRange5)))

private theorem localChecks (id : ℕ) (_ : address 747 id < 116067)
    (h : address 747 id < RankThreeLowData.upper 747) :
    moveTest (address 747 id) = true ∧
      let t := target (flat (address 747 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 747 id = address 747 0 + id := by simp only [address, Nat.add_zero]
  have lo : 93923 ≤ address 747 id := by rw [eq, start]; omega
  have hi : address 747 id < 94263 := by rwa [← stop]
  have paid := allMoves (address 747 id) lo hi
  change (moveTest (address 747 id) && decide
    (39721 ≤ target (flat (address 747 id)) ∧ target (flat (address 747 id)) < 40061)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked747Local : Checked (Archive.basis 3 747) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row747.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 747 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal747
    (row747.sound (by decide) tags747 terminal747 replay747) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index747.hits (RankThreeLowData.stars 747) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index747.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 747 localChecks id ordered f high


#print axioms checked747Local

end Levine.RankThreeLowCharts.Chart747
