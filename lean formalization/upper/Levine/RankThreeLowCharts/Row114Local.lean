import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart114SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart114SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart114SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart114SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart114SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart114SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Chart114SharedShards.MovesGroup002
import Levine.RankThreeLowCharts.Chart114SharedShards.MovesGroup003
import Levine.RankThreeLowCharts.Chart114SharedShards.MovesGroup004
import Levine.RankThreeLowCharts.Chart114SharedShards.MovesGroup005
import Levine.RankThreeLowCharts.Chart114SharedShards.MovesGroup006
import Levine.RankThreeLowCharts.Chart114SharedShards.MovesGroup007
import Levine.RankThreeLowCharts.Chart114SharedShards.MovesGroup008
import Levine.RankThreeLowCharts.Replay0114

namespace Levine.RankThreeLowCharts.Chart114
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 114 0 = 34349 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 114 = 36437 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 10937 11069 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 (SpaceCensus.CensusTable.join pricesRange3 pricesRange4))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange5 (SpaceCensus.CensusTable.join pricesRange6 pricesRange7)) (SpaceCensus.CensusTable.join pricesRange8 (SpaceCensus.CensusTable.join pricesRange9 pricesRange10))))

private theorem allMoves : Holds moveAndRange 34349 36437 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 movesRange3)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange4 movesRange5) (SpaceCensus.CensusTable.join movesRange6 movesRange7))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange8 movesRange9) (SpaceCensus.CensusTable.join movesRange10 movesRange11)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange12 movesRange13) (SpaceCensus.CensusTable.join movesRange14 movesRange15)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange16 movesRange17) (SpaceCensus.CensusTable.join movesRange18 movesRange19)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange20 movesRange21) (SpaceCensus.CensusTable.join movesRange22 movesRange23))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange24 movesRange25) (SpaceCensus.CensusTable.join movesRange26 movesRange27)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange28 movesRange29) (SpaceCensus.CensusTable.join movesRange30 (SpaceCensus.CensusTable.join movesRange31 movesRange32))))))

private theorem localChecks (id : ℕ) (_ : address 114 id < 116067)
    (h : address 114 id < RankThreeLowData.upper 114) :
    moveTest (address 114 id) = true ∧
      let t := target (flat (address 114 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 114 id = address 114 0 + id := by simp only [address, Nat.add_zero]
  have lo : 34349 ≤ address 114 id := by rw [eq, start]; omega
  have hi : address 114 id < 36437 := by rwa [← stop]
  have paid := allMoves (address 114 id) lo hi
  change (moveTest (address 114 id) && decide
    (10937 ≤ target (flat (address 114 id)) ∧ target (flat (address 114 id)) < 11069)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked114Local : Checked (Archive.basis 3 114) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row114.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 114 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal114
    (row114.sound (by decide) tags114 terminal114 replay114) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index114.hits (RankThreeLowData.stars 114) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index114.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 114 localChecks id ordered f high


#print axioms checked114Local

end Levine.RankThreeLowCharts.Chart114
