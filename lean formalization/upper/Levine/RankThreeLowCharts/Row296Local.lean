import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart296SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart296SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart296SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart296SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart296SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart296SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart296SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart296SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart296SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart296SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart296SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart296SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart296SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart296SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart296SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart296SharedShards.Moves007
import Levine.RankThreeLowCharts.Replay0296

namespace Levine.RankThreeLowCharts.Chart296
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 296 0 = 58377 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 296 = 58854 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 19166 19261 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 pricesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange4 pricesRange5) (SpaceCensus.CensusTable.join pricesRange6 pricesRange7)))

private theorem allMoves : Holds moveAndRange 58377 58854 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 movesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange4 movesRange5) (SpaceCensus.CensusTable.join movesRange6 movesRange7)))

private theorem localChecks (id : ℕ) (_ : address 296 id < 116067)
    (h : address 296 id < RankThreeLowData.upper 296) :
    moveTest (address 296 id) = true ∧
      let t := target (flat (address 296 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 296 id = address 296 0 + id := by simp only [address, Nat.add_zero]
  have lo : 58377 ≤ address 296 id := by rw [eq, start]; omega
  have hi : address 296 id < 58854 := by rwa [← stop]
  have paid := allMoves (address 296 id) lo hi
  change (moveTest (address 296 id) && decide
    (19166 ≤ target (flat (address 296 id)) ∧ target (flat (address 296 id)) < 19261)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked296Local : Checked (Archive.basis 3 296) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row296.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 296 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal296
    (row296.sound (by decide) tags296 terminal296 replay296) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index296.hits (RankThreeLowData.stars 296) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index296.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 296 localChecks id ordered f high


#print axioms checked296Local

end Levine.RankThreeLowCharts.Chart296
