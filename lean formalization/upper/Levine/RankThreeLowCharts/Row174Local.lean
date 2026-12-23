import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart174SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart174SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart174SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart174SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart174SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart174SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart174SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart174SharedShards.PricesGroup007
import Levine.RankThreeLowCharts.Chart174SharedShards.PricesGroup008
import Levine.RankThreeLowCharts.Chart174SharedShards.PricesGroup009
import Levine.RankThreeLowCharts.Chart174SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart174SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Replay0174

namespace Levine.RankThreeLowCharts.Chart174
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 174 0 = 41164 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 174 = 41523 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 13676 14035 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange3 pricesRange4) (SpaceCensus.CensusTable.join pricesRange5 pricesRange6))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange7 pricesRange8) (SpaceCensus.CensusTable.join pricesRange9 pricesRange10)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange11 pricesRange12) (SpaceCensus.CensusTable.join pricesRange13 pricesRange14)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange15 (SpaceCensus.CensusTable.join pricesRange16 pricesRange17)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange18 pricesRange19) (SpaceCensus.CensusTable.join pricesRange20 pricesRange21))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange22 pricesRange23) (SpaceCensus.CensusTable.join pricesRange24 pricesRange25)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange26 pricesRange27) (SpaceCensus.CensusTable.join pricesRange28 pricesRange29)))))

private theorem allMoves : Holds moveAndRange 41164 41523 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join movesRange3 (SpaceCensus.CensusTable.join movesRange4 movesRange5)))

private theorem localChecks (id : ℕ) (_ : address 174 id < 116067)
    (h : address 174 id < RankThreeLowData.upper 174) :
    moveTest (address 174 id) = true ∧
      let t := target (flat (address 174 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 174 id = address 174 0 + id := by simp only [address, Nat.add_zero]
  have lo : 41164 ≤ address 174 id := by rw [eq, start]; omega
  have hi : address 174 id < 41523 := by rwa [← stop]
  have paid := allMoves (address 174 id) lo hi
  change (moveTest (address 174 id) && decide
    (13676 ≤ target (flat (address 174 id)) ∧ target (flat (address 174 id)) < 14035)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked174Local : Checked (Archive.basis 3 174) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row174.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 174 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal174
    (row174.sound (by decide) tags174 terminal174 replay174) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index174.hits (RankThreeLowData.stars 174) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index174.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 174 localChecks id ordered f high


#print axioms checked174Local

end Levine.RankThreeLowCharts.Chart174
