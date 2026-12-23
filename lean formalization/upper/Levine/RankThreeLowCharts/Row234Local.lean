import Levine.RankThreeLowCharts.Chart234SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart234SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart234SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart234SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart234SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart234SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart234SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart234SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart234SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart234SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart234SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart234SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart234SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart234SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart234SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart234SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart234SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart234SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart234SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart234SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart234SharedShards.Moves013
import Levine.RankThreeLowCharts.Chart234SharedShards.Moves014
import Levine.RankThreeLowCharts.Chart234SharedShards.Moves015
import Levine.RankThreeLowCharts.Chart234SharedShards.Moves016
import Levine.RankThreeLowCharts.Chart234SharedShards.Moves017
import Levine.RankThreeLowCharts.Chart234SharedShards.Moves018
import Levine.RankThreeLowCharts.Chart234SharedShards.Moves019
import Levine.RankThreeLowCharts.Chart234SharedShards.Moves020
import Levine.RankThreeLowCharts.Chart234SharedShards.Moves021
import Levine.RankThreeLowCharts.Chart234SharedShards.Moves022
import Levine.RankThreeLowCharts.Replay0234

namespace Levine.RankThreeLowCharts.Chart234
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 234 0 = 45846 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 234 = 47295 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 16711 16792 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange3 pricesRange4) (SpaceCensus.CensusTable.join pricesRange5 pricesRange6)))

private theorem allMoves : Holds moveAndRange 45846 47295 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 (SpaceCensus.CensusTable.join movesRange3 movesRange4))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange5 (SpaceCensus.CensusTable.join movesRange6 movesRange7)) (SpaceCensus.CensusTable.join movesRange8 (SpaceCensus.CensusTable.join movesRange9 movesRange10)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange11 (SpaceCensus.CensusTable.join movesRange12 movesRange13)) (SpaceCensus.CensusTable.join movesRange14 (SpaceCensus.CensusTable.join movesRange15 movesRange16))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange17 (SpaceCensus.CensusTable.join movesRange18 movesRange19)) (SpaceCensus.CensusTable.join movesRange20 (SpaceCensus.CensusTable.join movesRange21 movesRange22)))))

private theorem localChecks (id : ℕ) (_ : address 234 id < 116067)
    (h : address 234 id < RankThreeLowData.upper 234) :
    moveTest (address 234 id) = true ∧
      let t := target (flat (address 234 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 234 id = address 234 0 + id := by simp only [address, Nat.add_zero]
  have lo : 45846 ≤ address 234 id := by rw [eq, start]; omega
  have hi : address 234 id < 47295 := by rwa [← stop]
  have paid := allMoves (address 234 id) lo hi
  change (moveTest (address 234 id) && decide
    (16711 ≤ target (flat (address 234 id)) ∧ target (flat (address 234 id)) < 16792)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked234Local : Checked (Archive.basis 3 234) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row234.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 234 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal234
    (row234.sound (by decide) tags234 terminal234 replay234) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index234.hits (RankThreeLowData.stars 234) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index234.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 234 localChecks id ordered f high


#print axioms checked234Local

end Levine.RankThreeLowCharts.Chart234
