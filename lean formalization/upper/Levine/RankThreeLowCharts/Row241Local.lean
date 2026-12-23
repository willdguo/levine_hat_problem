import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart241SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart241SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart241SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart241SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart241SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart241SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart241SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart241SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart241SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart241SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart241SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart241SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart241SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart241SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart241SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart241SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart241SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart241SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart241SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart241SharedShards.Moves013
import Levine.RankThreeLowCharts.Chart241SharedShards.Moves014
import Levine.RankThreeLowCharts.Chart241SharedShards.Moves015
import Levine.RankThreeLowCharts.Replay0241

namespace Levine.RankThreeLowCharts.Chart241
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 241 0 = 48706 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 241 = 49685 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 17013 17080 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join pricesRange3 (SpaceCensus.CensusTable.join pricesRange4 pricesRange5)))

private theorem allMoves : Holds moveAndRange 48706 49685 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 movesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange4 movesRange5) (SpaceCensus.CensusTable.join movesRange6 movesRange7))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange8 movesRange9) (SpaceCensus.CensusTable.join movesRange10 movesRange11)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange12 movesRange13) (SpaceCensus.CensusTable.join movesRange14 movesRange15))))

private theorem localChecks (id : ℕ) (_ : address 241 id < 116067)
    (h : address 241 id < RankThreeLowData.upper 241) :
    moveTest (address 241 id) = true ∧
      let t := target (flat (address 241 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 241 id = address 241 0 + id := by simp only [address, Nat.add_zero]
  have lo : 48706 ≤ address 241 id := by rw [eq, start]; omega
  have hi : address 241 id < 49685 := by rwa [← stop]
  have paid := allMoves (address 241 id) lo hi
  change (moveTest (address 241 id) && decide
    (17013 ≤ target (flat (address 241 id)) ∧ target (flat (address 241 id)) < 17080)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked241Local : Checked (Archive.basis 3 241) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row241.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 241 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal241
    (row241.sound (by decide) tags241 terminal241 replay241) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index241.hits (RankThreeLowData.stars 241) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index241.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 241 localChecks id ordered f high


#print axioms checked241Local

end Levine.RankThreeLowCharts.Chart241
