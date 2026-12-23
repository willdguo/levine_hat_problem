import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart735SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart735SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart735SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart735SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart735SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart735SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart735SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart735SharedShards.PricesGroup007
import Levine.RankThreeLowCharts.Chart735SharedShards.PricesGroup008
import Levine.RankThreeLowCharts.Chart735SharedShards.PricesGroup009
import Levine.RankThreeLowCharts.Chart735SharedShards.PricesGroup010
import Levine.RankThreeLowCharts.Chart735SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart735SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Replay0735

namespace Levine.RankThreeLowCharts.Chart735
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 735 0 = 93205 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 735 = 93573 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 39003 39371 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange3 pricesRange4) (SpaceCensus.CensusTable.join pricesRange5 pricesRange6))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange7 pricesRange8) (SpaceCensus.CensusTable.join pricesRange9 pricesRange10)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange11 pricesRange12) (SpaceCensus.CensusTable.join pricesRange13 pricesRange14)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange15 pricesRange16) (SpaceCensus.CensusTable.join pricesRange17 pricesRange18)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange19 pricesRange20) (SpaceCensus.CensusTable.join pricesRange21 pricesRange22))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange23 pricesRange24) (SpaceCensus.CensusTable.join pricesRange25 pricesRange26)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange27 pricesRange28) (SpaceCensus.CensusTable.join pricesRange29 pricesRange30)))))

private theorem allMoves : Holds moveAndRange 93205 93573 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join movesRange3 (SpaceCensus.CensusTable.join movesRange4 movesRange5)))

private theorem localChecks (id : ℕ) (_ : address 735 id < 116067)
    (h : address 735 id < RankThreeLowData.upper 735) :
    moveTest (address 735 id) = true ∧
      let t := target (flat (address 735 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 735 id = address 735 0 + id := by simp only [address, Nat.add_zero]
  have lo : 93205 ≤ address 735 id := by rw [eq, start]; omega
  have hi : address 735 id < 93573 := by rwa [← stop]
  have paid := allMoves (address 735 id) lo hi
  change (moveTest (address 735 id) && decide
    (39003 ≤ target (flat (address 735 id)) ∧ target (flat (address 735 id)) < 39371)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked735Local : Checked (Archive.basis 3 735) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row735.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 735 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal735
    (row735.sound (by decide) tags735 terminal735 replay735) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index735.hits (RankThreeLowData.stars 735) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index735.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 735 localChecks id ordered f high


#print axioms checked735Local

end Levine.RankThreeLowCharts.Chart735
