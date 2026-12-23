import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart287SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart287SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart287SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart287SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart287SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart287SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart287SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart287SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart287SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart287SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart287SharedShards.Moves005
import Levine.RankThreeLowCharts.Replay0287

namespace Levine.RankThreeLowCharts.Chart287
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 287 0 = 57873 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 287 = 58209 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 19087 19143 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 (SpaceCensus.CensusTable.join pricesRange3 pricesRange4)))

private theorem allMoves : Holds moveAndRange 57873 58209 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join movesRange3 (SpaceCensus.CensusTable.join movesRange4 movesRange5)))

private theorem localChecks (id : ℕ) (_ : address 287 id < 116067)
    (h : address 287 id < RankThreeLowData.upper 287) :
    moveTest (address 287 id) = true ∧
      let t := target (flat (address 287 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 287 id = address 287 0 + id := by simp only [address, Nat.add_zero]
  have lo : 57873 ≤ address 287 id := by rw [eq, start]; omega
  have hi : address 287 id < 58209 := by rwa [← stop]
  have paid := allMoves (address 287 id) lo hi
  change (moveTest (address 287 id) && decide
    (19087 ≤ target (flat (address 287 id)) ∧ target (flat (address 287 id)) < 19143)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked287Local : Checked (Archive.basis 3 287) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row287.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 287 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal287
    (row287.sound (by decide) tags287 terminal287 replay287) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index287.hits (RankThreeLowData.stars 287) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index287.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 287 localChecks id ordered f high


#print axioms checked287Local

end Levine.RankThreeLowCharts.Chart287
