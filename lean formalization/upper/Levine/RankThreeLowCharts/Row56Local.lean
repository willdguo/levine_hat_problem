import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart56SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart56SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart56SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart56SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart56SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart56SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart56SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart56SharedShards.PricesGroup007
import Levine.RankThreeLowCharts.Chart56SharedShards.PricesGroup008
import Levine.RankThreeLowCharts.Chart56SharedShards.PricesGroup009
import Levine.RankThreeLowCharts.Chart56SharedShards.PricesGroup010
import Levine.RankThreeLowCharts.Chart56SharedShards.PricesGroup011
import Levine.RankThreeLowCharts.Chart56SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart56SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Chart56SharedShards.MovesGroup002
import Levine.RankThreeLowCharts.Chart56SharedShards.MovesGroup003
import Levine.RankThreeLowCharts.Replay0056

namespace Levine.RankThreeLowCharts.Chart56
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 56 0 = 25133 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 56 = 25991 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 5302 5728 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange4 pricesRange5) (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange9 pricesRange10) (SpaceCensus.CensusTable.join pricesRange11 pricesRange12)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange13 pricesRange14) (SpaceCensus.CensusTable.join pricesRange15 (SpaceCensus.CensusTable.join pricesRange16 pricesRange17))))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange18 pricesRange19) (SpaceCensus.CensusTable.join pricesRange20 pricesRange21)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange22 pricesRange23) (SpaceCensus.CensusTable.join pricesRange24 (SpaceCensus.CensusTable.join pricesRange25 pricesRange26)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange27 pricesRange28) (SpaceCensus.CensusTable.join pricesRange29 pricesRange30)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange31 pricesRange32) (SpaceCensus.CensusTable.join pricesRange33 (SpaceCensus.CensusTable.join pricesRange34 pricesRange35))))))

private theorem allMoves : Holds moveAndRange 25133 25991 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange3 movesRange4) (SpaceCensus.CensusTable.join movesRange5 movesRange6))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange7 (SpaceCensus.CensusTable.join movesRange8 movesRange9)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange10 movesRange11) (SpaceCensus.CensusTable.join movesRange12 movesRange13))))

private theorem localChecks (id : ℕ) (_ : address 56 id < 116067)
    (h : address 56 id < RankThreeLowData.upper 56) :
    moveTest (address 56 id) = true ∧
      let t := target (flat (address 56 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 56 id = address 56 0 + id := by simp only [address, Nat.add_zero]
  have lo : 25133 ≤ address 56 id := by rw [eq, start]; omega
  have hi : address 56 id < 25991 := by rwa [← stop]
  have paid := allMoves (address 56 id) lo hi
  change (moveTest (address 56 id) && decide
    (5302 ≤ target (flat (address 56 id)) ∧ target (flat (address 56 id)) < 5728)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked56Local : Checked (Archive.basis 3 56) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row56.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 56 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal56
    (row56.sound (by decide) tags56 terminal56 replay56) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index56.hits (RankThreeLowData.stars 56) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index56.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 56 localChecks id ordered f high


#print axioms checked56Local

end Levine.RankThreeLowCharts.Chart56
