import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart5SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart5SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart5SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart5SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart5SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart5SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart5SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart5SharedShards.PricesGroup007
import Levine.RankThreeLowCharts.Chart5SharedShards.PricesGroup008
import Levine.RankThreeLowCharts.Chart5SharedShards.PricesGroup009
import Levine.RankThreeLowCharts.Chart5SharedShards.PricesGroup010
import Levine.RankThreeLowCharts.Chart5SharedShards.PricesGroup011
import Levine.RankThreeLowCharts.Chart5SharedShards.PricesGroup012
import Levine.RankThreeLowCharts.Chart5SharedShards.PricesGroup013
import Levine.RankThreeLowCharts.Chart5SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart5SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Chart5SharedShards.MovesGroup002
import Levine.RankThreeLowCharts.Chart5SharedShards.MovesGroup003
import Levine.RankThreeLowCharts.Chart5SharedShards.MovesGroup004
import Levine.RankThreeLowCharts.Chart5SharedShards.MovesGroup005
import Levine.RankThreeLowCharts.Replay0005

namespace Levine.RankThreeLowCharts.Chart5
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 5 0 = 9564 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 5 = 11054 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 816 1320 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 (SpaceCensus.CensusTable.join pricesRange3 pricesRange4))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange5 pricesRange6) (SpaceCensus.CensusTable.join pricesRange7 (SpaceCensus.CensusTable.join pricesRange8 pricesRange9)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange10 pricesRange11) (SpaceCensus.CensusTable.join pricesRange12 (SpaceCensus.CensusTable.join pricesRange13 pricesRange14))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange15 (SpaceCensus.CensusTable.join pricesRange16 pricesRange17)) (SpaceCensus.CensusTable.join pricesRange18 (SpaceCensus.CensusTable.join pricesRange19 pricesRange20))))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange21 pricesRange22) (SpaceCensus.CensusTable.join pricesRange23 (SpaceCensus.CensusTable.join pricesRange24 pricesRange25))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange26 pricesRange27) (SpaceCensus.CensusTable.join pricesRange28 (SpaceCensus.CensusTable.join pricesRange29 pricesRange30)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange31 pricesRange32) (SpaceCensus.CensusTable.join pricesRange33 (SpaceCensus.CensusTable.join pricesRange34 pricesRange35))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange36 (SpaceCensus.CensusTable.join pricesRange37 pricesRange38)) (SpaceCensus.CensusTable.join pricesRange39 (SpaceCensus.CensusTable.join pricesRange40 pricesRange41))))))

private theorem allMoves : Holds moveAndRange 9564 11054 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join movesRange3 (SpaceCensus.CensusTable.join movesRange4 movesRange5))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange6 (SpaceCensus.CensusTable.join movesRange7 movesRange8)) (SpaceCensus.CensusTable.join movesRange9 (SpaceCensus.CensusTable.join movesRange10 movesRange11)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange12 (SpaceCensus.CensusTable.join movesRange13 movesRange14)) (SpaceCensus.CensusTable.join movesRange15 (SpaceCensus.CensusTable.join movesRange16 movesRange17))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange18 (SpaceCensus.CensusTable.join movesRange19 movesRange20)) (SpaceCensus.CensusTable.join movesRange21 (SpaceCensus.CensusTable.join movesRange22 movesRange23)))))

private theorem localChecks (id : ℕ) (_ : address 5 id < 116067)
    (h : address 5 id < RankThreeLowData.upper 5) :
    moveTest (address 5 id) = true ∧
      let t := target (flat (address 5 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 5 id = address 5 0 + id := by simp only [address, Nat.add_zero]
  have lo : 9564 ≤ address 5 id := by rw [eq, start]; omega
  have hi : address 5 id < 11054 := by rwa [← stop]
  have paid := allMoves (address 5 id) lo hi
  change (moveTest (address 5 id) && decide
    (816 ≤ target (flat (address 5 id)) ∧ target (flat (address 5 id)) < 1320)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked5Local : Checked (Archive.basis 3 5) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row5.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 5 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal5
    (row5.sound (by decide) tags5 terminal5 replay5) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index5.hits (RankThreeLowData.stars 5) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index5.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 5 localChecks id ordered f high


#print axioms checked5Local

end Levine.RankThreeLowCharts.Chart5
