import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart622SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart622SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart622SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart622SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart622SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart622SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart622SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart622SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart622SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart622SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart622SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart622SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart622SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart622SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart622SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart622SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart622SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart622SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart622SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart622SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart622SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart622SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart622SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart622SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart622SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart622SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart622SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart622SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart622SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart622SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart622SharedShards.Moves008
import Levine.RankThreeLowCharts.Replay0622

namespace Levine.RankThreeLowCharts.Chart622
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 622 0 = 86463 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 622 = 86977 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 35082 35339 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 (SpaceCensus.CensusTable.join pricesRange3 pricesRange4))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange5 (SpaceCensus.CensusTable.join pricesRange6 pricesRange7)) (SpaceCensus.CensusTable.join pricesRange8 (SpaceCensus.CensusTable.join pricesRange9 pricesRange10)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange11 pricesRange12) (SpaceCensus.CensusTable.join pricesRange13 (SpaceCensus.CensusTable.join pricesRange14 pricesRange15))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange16 (SpaceCensus.CensusTable.join pricesRange17 pricesRange18)) (SpaceCensus.CensusTable.join pricesRange19 (SpaceCensus.CensusTable.join pricesRange20 pricesRange21)))))

private theorem allMoves : Holds moveAndRange 86463 86977 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 movesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange4 movesRange5) (SpaceCensus.CensusTable.join movesRange6 (SpaceCensus.CensusTable.join movesRange7 movesRange8))))

private theorem localChecks (id : ℕ) (_ : address 622 id < 116067)
    (h : address 622 id < RankThreeLowData.upper 622) :
    moveTest (address 622 id) = true ∧
      let t := target (flat (address 622 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 622 id = address 622 0 + id := by simp only [address, Nat.add_zero]
  have lo : 86463 ≤ address 622 id := by rw [eq, start]; omega
  have hi : address 622 id < 86977 := by rwa [← stop]
  have paid := allMoves (address 622 id) lo hi
  change (moveTest (address 622 id) && decide
    (35082 ≤ target (flat (address 622 id)) ∧ target (flat (address 622 id)) < 35339)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked622Local : Checked (Archive.basis 3 622) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row622.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 622 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal622
    (row622.sound (by decide) tags622 terminal622 replay622) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index622.hits (RankThreeLowData.stars 622) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index622.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 622 localChecks id ordered f high


#print axioms checked622Local

end Levine.RankThreeLowCharts.Chart622
