import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart376SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart376SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart376SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart376SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart376SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart376SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart376SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart376SharedShards.PricesGroup007
import Levine.RankThreeLowCharts.Chart376SharedShards.PricesGroup008
import Levine.RankThreeLowCharts.Chart376SharedShards.PricesGroup009
import Levine.RankThreeLowCharts.Chart376SharedShards.PricesGroup010
import Levine.RankThreeLowCharts.Chart376SharedShards.PricesGroup011
import Levine.RankThreeLowCharts.Chart376SharedShards.PricesGroup012
import Levine.RankThreeLowCharts.Chart376SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart376SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Replay0376

namespace Levine.RankThreeLowCharts.Chart376
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 376 0 = 65737 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 376 = 66174 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 22693 23130 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange4 pricesRange5) (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange9 pricesRange10) (SpaceCensus.CensusTable.join pricesRange11 pricesRange12)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange13 pricesRange14) (SpaceCensus.CensusTable.join pricesRange15 (SpaceCensus.CensusTable.join pricesRange16 pricesRange17))))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange18 pricesRange19) (SpaceCensus.CensusTable.join pricesRange20 pricesRange21)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange22 pricesRange23) (SpaceCensus.CensusTable.join pricesRange24 (SpaceCensus.CensusTable.join pricesRange25 pricesRange26)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange27 pricesRange28) (SpaceCensus.CensusTable.join pricesRange29 (SpaceCensus.CensusTable.join pricesRange30 pricesRange31))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange32 pricesRange33) (SpaceCensus.CensusTable.join pricesRange34 (SpaceCensus.CensusTable.join pricesRange35 pricesRange36))))))

private theorem allMoves : Holds moveAndRange 65737 66174 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange3 movesRange4) (SpaceCensus.CensusTable.join movesRange5 movesRange6)))

private theorem localChecks (id : ℕ) (_ : address 376 id < 116067)
    (h : address 376 id < RankThreeLowData.upper 376) :
    moveTest (address 376 id) = true ∧
      let t := target (flat (address 376 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 376 id = address 376 0 + id := by simp only [address, Nat.add_zero]
  have lo : 65737 ≤ address 376 id := by rw [eq, start]; omega
  have hi : address 376 id < 66174 := by rwa [← stop]
  have paid := allMoves (address 376 id) lo hi
  change (moveTest (address 376 id) && decide
    (22693 ≤ target (flat (address 376 id)) ∧ target (flat (address 376 id)) < 23130)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked376Local : Checked (Archive.basis 3 376) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row376.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 376 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal376
    (row376.sound (by decide) tags376 terminal376 replay376) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index376.hits (RankThreeLowData.stars 376) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index376.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 376 localChecks id ordered f high


#print axioms checked376Local

end Levine.RankThreeLowCharts.Chart376
