import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart77SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart77SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart77SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart77SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart77SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart77SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart77SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart77SharedShards.PricesGroup007
import Levine.RankThreeLowCharts.Chart77SharedShards.PricesGroup008
import Levine.RankThreeLowCharts.Chart77SharedShards.PricesGroup009
import Levine.RankThreeLowCharts.Chart77SharedShards.PricesGroup010
import Levine.RankThreeLowCharts.Chart77SharedShards.PricesGroup011
import Levine.RankThreeLowCharts.Chart77SharedShards.PricesGroup012
import Levine.RankThreeLowCharts.Chart77SharedShards.PricesGroup013
import Levine.RankThreeLowCharts.Chart77SharedShards.PricesGroup014
import Levine.RankThreeLowCharts.Chart77SharedShards.PricesGroup015
import Levine.RankThreeLowCharts.Chart77SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart77SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Chart77SharedShards.MovesGroup002
import Levine.RankThreeLowCharts.Replay0077

namespace Levine.RankThreeLowCharts.Chart77
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 77 0 = 28105 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 77 = 28681 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 7182 7758 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join pricesRange3 (SpaceCensus.CensusTable.join pricesRange4 pricesRange5))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8)) (SpaceCensus.CensusTable.join pricesRange9 (SpaceCensus.CensusTable.join pricesRange10 pricesRange11)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange12 (SpaceCensus.CensusTable.join pricesRange13 pricesRange14)) (SpaceCensus.CensusTable.join pricesRange15 (SpaceCensus.CensusTable.join pricesRange16 pricesRange17))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange18 (SpaceCensus.CensusTable.join pricesRange19 pricesRange20)) (SpaceCensus.CensusTable.join pricesRange21 (SpaceCensus.CensusTable.join pricesRange22 pricesRange23))))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange24 (SpaceCensus.CensusTable.join pricesRange25 pricesRange26)) (SpaceCensus.CensusTable.join pricesRange27 (SpaceCensus.CensusTable.join pricesRange28 pricesRange29))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange30 (SpaceCensus.CensusTable.join pricesRange31 pricesRange32)) (SpaceCensus.CensusTable.join pricesRange33 (SpaceCensus.CensusTable.join pricesRange34 pricesRange35)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange36 (SpaceCensus.CensusTable.join pricesRange37 pricesRange38)) (SpaceCensus.CensusTable.join pricesRange39 (SpaceCensus.CensusTable.join pricesRange40 pricesRange41))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange42 (SpaceCensus.CensusTable.join pricesRange43 pricesRange44)) (SpaceCensus.CensusTable.join pricesRange45 (SpaceCensus.CensusTable.join pricesRange46 pricesRange47))))))

private theorem allMoves : Holds moveAndRange 28105 28681 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 movesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange4 movesRange5) (SpaceCensus.CensusTable.join movesRange6 (SpaceCensus.CensusTable.join movesRange7 movesRange8))))

private theorem localChecks (id : ℕ) (_ : address 77 id < 116067)
    (h : address 77 id < RankThreeLowData.upper 77) :
    moveTest (address 77 id) = true ∧
      let t := target (flat (address 77 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 77 id = address 77 0 + id := by simp only [address, Nat.add_zero]
  have lo : 28105 ≤ address 77 id := by rw [eq, start]; omega
  have hi : address 77 id < 28681 := by rwa [← stop]
  have paid := allMoves (address 77 id) lo hi
  change (moveTest (address 77 id) && decide
    (7182 ≤ target (flat (address 77 id)) ∧ target (flat (address 77 id)) < 7758)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked77Local : Checked (Archive.basis 3 77) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row77.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 77 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal77
    (row77.sound (by decide) tags77 terminal77 replay77) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index77.hits (RankThreeLowData.stars 77) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index77.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 77 localChecks id ordered f high


#print axioms checked77Local

end Levine.RankThreeLowCharts.Chart77
