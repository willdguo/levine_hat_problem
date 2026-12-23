import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart371SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart371SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart371SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart371SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart371SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart371SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart371SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart371SharedShards.PricesGroup007
import Levine.RankThreeLowCharts.Chart371SharedShards.PricesGroup008
import Levine.RankThreeLowCharts.Chart371SharedShards.PricesGroup009
import Levine.RankThreeLowCharts.Chart371SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart371SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Chart371SharedShards.MovesGroup002
import Levine.RankThreeLowCharts.Replay0371

namespace Levine.RankThreeLowCharts.Chart371
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 371 0 = 63821 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 371 = 64367 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 21979 22338 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange3 pricesRange4) (SpaceCensus.CensusTable.join pricesRange5 pricesRange6))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange7 pricesRange8) (SpaceCensus.CensusTable.join pricesRange9 pricesRange10)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange11 pricesRange12) (SpaceCensus.CensusTable.join pricesRange13 pricesRange14)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange15 (SpaceCensus.CensusTable.join pricesRange16 pricesRange17)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange18 pricesRange19) (SpaceCensus.CensusTable.join pricesRange20 pricesRange21))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange22 pricesRange23) (SpaceCensus.CensusTable.join pricesRange24 pricesRange25)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange26 pricesRange27) (SpaceCensus.CensusTable.join pricesRange28 pricesRange29)))))

private theorem allMoves : Holds moveAndRange 63821 64367 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 movesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange4 movesRange5) (SpaceCensus.CensusTable.join movesRange6 (SpaceCensus.CensusTable.join movesRange7 movesRange8))))

private theorem localChecks (id : ℕ) (_ : address 371 id < 116067)
    (h : address 371 id < RankThreeLowData.upper 371) :
    moveTest (address 371 id) = true ∧
      let t := target (flat (address 371 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 371 id = address 371 0 + id := by simp only [address, Nat.add_zero]
  have lo : 63821 ≤ address 371 id := by rw [eq, start]; omega
  have hi : address 371 id < 64367 := by rwa [← stop]
  have paid := allMoves (address 371 id) lo hi
  change (moveTest (address 371 id) && decide
    (21979 ≤ target (flat (address 371 id)) ∧ target (flat (address 371 id)) < 22338)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked371Local : Checked (Archive.basis 3 371) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row371.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 371 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal371
    (row371.sound (by decide) tags371 terminal371 replay371) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index371.hits (RankThreeLowData.stars 371) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index371.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 371 localChecks id ordered f high


#print axioms checked371Local

end Levine.RankThreeLowCharts.Chart371
