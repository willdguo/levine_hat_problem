import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart78SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart78SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart78SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart78SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart78SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart78SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart78SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart78SharedShards.PricesGroup007
import Levine.RankThreeLowCharts.Chart78SharedShards.PricesGroup008
import Levine.RankThreeLowCharts.Chart78SharedShards.PricesGroup009
import Levine.RankThreeLowCharts.Chart78SharedShards.PricesGroup010
import Levine.RankThreeLowCharts.Chart78SharedShards.PricesGroup011
import Levine.RankThreeLowCharts.Chart78SharedShards.PricesGroup012
import Levine.RankThreeLowCharts.Chart78SharedShards.PricesGroup013
import Levine.RankThreeLowCharts.Chart78SharedShards.PricesGroup014
import Levine.RankThreeLowCharts.Chart78SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart78SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Chart78SharedShards.MovesGroup002
import Levine.RankThreeLowCharts.Replay0078

namespace Levine.RankThreeLowCharts.Chart78
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 78 0 = 28681 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 78 = 29218 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 7758 8295 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 (SpaceCensus.CensusTable.join pricesRange3 pricesRange4))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange5 (SpaceCensus.CensusTable.join pricesRange6 pricesRange7)) (SpaceCensus.CensusTable.join pricesRange8 (SpaceCensus.CensusTable.join pricesRange9 pricesRange10)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange11 pricesRange12) (SpaceCensus.CensusTable.join pricesRange13 (SpaceCensus.CensusTable.join pricesRange14 pricesRange15))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange16 (SpaceCensus.CensusTable.join pricesRange17 pricesRange18)) (SpaceCensus.CensusTable.join pricesRange19 (SpaceCensus.CensusTable.join pricesRange20 pricesRange21))))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange22 pricesRange23) (SpaceCensus.CensusTable.join pricesRange24 (SpaceCensus.CensusTable.join pricesRange25 pricesRange26))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange27 (SpaceCensus.CensusTable.join pricesRange28 pricesRange29)) (SpaceCensus.CensusTable.join pricesRange30 (SpaceCensus.CensusTable.join pricesRange31 pricesRange32)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange33 (SpaceCensus.CensusTable.join pricesRange34 pricesRange35)) (SpaceCensus.CensusTable.join pricesRange36 (SpaceCensus.CensusTable.join pricesRange37 pricesRange38))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange39 (SpaceCensus.CensusTable.join pricesRange40 pricesRange41)) (SpaceCensus.CensusTable.join pricesRange42 (SpaceCensus.CensusTable.join pricesRange43 pricesRange44))))))

private theorem allMoves : Holds moveAndRange 28681 29218 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 movesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange4 movesRange5) (SpaceCensus.CensusTable.join movesRange6 (SpaceCensus.CensusTable.join movesRange7 movesRange8))))

private theorem localChecks (id : ℕ) (_ : address 78 id < 116067)
    (h : address 78 id < RankThreeLowData.upper 78) :
    moveTest (address 78 id) = true ∧
      let t := target (flat (address 78 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 78 id = address 78 0 + id := by simp only [address, Nat.add_zero]
  have lo : 28681 ≤ address 78 id := by rw [eq, start]; omega
  have hi : address 78 id < 29218 := by rwa [← stop]
  have paid := allMoves (address 78 id) lo hi
  change (moveTest (address 78 id) && decide
    (7758 ≤ target (flat (address 78 id)) ∧ target (flat (address 78 id)) < 8295)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked78Local : Checked (Archive.basis 3 78) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row78.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 78 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal78
    (row78.sound (by decide) tags78 terminal78 replay78) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index78.hits (RankThreeLowData.stars 78) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index78.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 78 localChecks id ordered f high


#print axioms checked78Local

end Levine.RankThreeLowCharts.Chart78
