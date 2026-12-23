import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart720SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart720SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart720SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart720SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart720SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart720SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart720SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart720SharedShards.PricesGroup007
import Levine.RankThreeLowCharts.Chart720SharedShards.PricesGroup008
import Levine.RankThreeLowCharts.Chart720SharedShards.PricesGroup009
import Levine.RankThreeLowCharts.Chart720SharedShards.PricesGroup010
import Levine.RankThreeLowCharts.Chart720SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart720SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Replay0720

namespace Levine.RankThreeLowCharts.Chart720
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 720 0 = 91981 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 720 = 92363 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 38308 38690 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange4 pricesRange5) (SpaceCensus.CensusTable.join pricesRange6 pricesRange7))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange8 pricesRange9) (SpaceCensus.CensusTable.join pricesRange10 pricesRange11)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange12 pricesRange13) (SpaceCensus.CensusTable.join pricesRange14 pricesRange15)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange16 pricesRange17) (SpaceCensus.CensusTable.join pricesRange18 pricesRange19)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange20 pricesRange21) (SpaceCensus.CensusTable.join pricesRange22 pricesRange23))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange24 pricesRange25) (SpaceCensus.CensusTable.join pricesRange26 pricesRange27)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange28 pricesRange29) (SpaceCensus.CensusTable.join pricesRange30 pricesRange31)))))

private theorem allMoves : Holds moveAndRange 91981 92363 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join movesRange3 (SpaceCensus.CensusTable.join movesRange4 movesRange5)))

private theorem localChecks (id : ℕ) (_ : address 720 id < 116067)
    (h : address 720 id < RankThreeLowData.upper 720) :
    moveTest (address 720 id) = true ∧
      let t := target (flat (address 720 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 720 id = address 720 0 + id := by simp only [address, Nat.add_zero]
  have lo : 91981 ≤ address 720 id := by rw [eq, start]; omega
  have hi : address 720 id < 92363 := by rwa [← stop]
  have paid := allMoves (address 720 id) lo hi
  change (moveTest (address 720 id) && decide
    (38308 ≤ target (flat (address 720 id)) ∧ target (flat (address 720 id)) < 38690)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked720Local : Checked (Archive.basis 3 720) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row720.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 720 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal720
    (row720.sound (by decide) tags720 terminal720 replay720) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index720.hits (RankThreeLowData.stars 720) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index720.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 720 localChecks id ordered f high


#print axioms checked720Local

end Levine.RankThreeLowCharts.Chart720
