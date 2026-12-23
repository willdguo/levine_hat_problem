import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart891SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart891SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart891SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart891SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart891SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart891SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart891SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart891SharedShards.PricesGroup007
import Levine.RankThreeLowCharts.Chart891SharedShards.PricesGroup008
import Levine.RankThreeLowCharts.Chart891SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart891SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Replay0891

namespace Levine.RankThreeLowCharts.Chart891
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 891 0 = 100129 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 891 = 100447 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 42718 43036 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join pricesRange3 (SpaceCensus.CensusTable.join pricesRange4 pricesRange5))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange9 pricesRange10) (SpaceCensus.CensusTable.join pricesRange11 pricesRange12)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange13 (SpaceCensus.CensusTable.join pricesRange14 pricesRange15)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange16 pricesRange17) (SpaceCensus.CensusTable.join pricesRange18 pricesRange19))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange20 (SpaceCensus.CensusTable.join pricesRange21 pricesRange22)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange23 pricesRange24) (SpaceCensus.CensusTable.join pricesRange25 pricesRange26)))))

private theorem allMoves : Holds moveAndRange 100129 100447 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 (SpaceCensus.CensusTable.join movesRange3 movesRange4)))

private theorem localChecks (id : ℕ) (_ : address 891 id < 116067)
    (h : address 891 id < RankThreeLowData.upper 891) :
    moveTest (address 891 id) = true ∧
      let t := target (flat (address 891 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 891 id = address 891 0 + id := by simp only [address, Nat.add_zero]
  have lo : 100129 ≤ address 891 id := by rw [eq, start]; omega
  have hi : address 891 id < 100447 := by rwa [← stop]
  have paid := allMoves (address 891 id) lo hi
  change (moveTest (address 891 id) && decide
    (42718 ≤ target (flat (address 891 id)) ∧ target (flat (address 891 id)) < 43036)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked891Local : Checked (Archive.basis 3 891) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row891.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 891 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal891
    (row891.sound (by decide) tags891 terminal891 replay891) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index891.hits (RankThreeLowData.stars 891) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index891.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 891 localChecks id ordered f high


#print axioms checked891Local

end Levine.RankThreeLowCharts.Chart891
