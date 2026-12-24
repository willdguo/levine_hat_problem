import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart437SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart437SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart437SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart437SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart437SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart437SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart437SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart437SharedShards.PricesGroup007
import Levine.RankThreeLowCharts.Chart437SharedShards.PricesGroup008
import Levine.RankThreeLowCharts.Chart437SharedShards.PricesGroup009
import Levine.RankThreeLowCharts.Chart437SharedShards.PricesGroup010
import Levine.RankThreeLowCharts.Chart437SharedShards.PricesGroup011
import Levine.RankThreeLowCharts.Chart437SharedShards.PricesGroup012
import Levine.RankThreeLowCharts.Chart437SharedShards.PricesGroup013
import Levine.RankThreeLowCharts.Chart437SharedShards.PricesGroup014
import Levine.RankThreeLowCharts.Chart437SharedShards.PricesGroup015
import Levine.RankThreeLowCharts.Chart437SharedShards.PricesGroup016
import Levine.RankThreeLowCharts.Chart437SharedShards.PricesGroup017
import Levine.RankThreeLowCharts.Chart437SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart437SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Chart437SharedShards.MovesGroup002
import Levine.RankThreeLowCharts.Replay0437

namespace Levine.RankThreeLowCharts.Chart437
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 437 0 = 71053 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 437 = 71686 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 25708 26341 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join pricesRange3 (SpaceCensus.CensusTable.join pricesRange4 pricesRange5))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange6 (SpaceCensus.CensusTable.join pricesRange7 pricesRange8)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange9 pricesRange10) (SpaceCensus.CensusTable.join pricesRange11 pricesRange12)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange13 (SpaceCensus.CensusTable.join pricesRange14 pricesRange15)) (SpaceCensus.CensusTable.join pricesRange16 (SpaceCensus.CensusTable.join pricesRange17 pricesRange18))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange19 (SpaceCensus.CensusTable.join pricesRange20 pricesRange21)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange22 pricesRange23) (SpaceCensus.CensusTable.join pricesRange24 pricesRange25))))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange26 (SpaceCensus.CensusTable.join pricesRange27 pricesRange28)) (SpaceCensus.CensusTable.join pricesRange29 (SpaceCensus.CensusTable.join pricesRange30 pricesRange31))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange32 (SpaceCensus.CensusTable.join pricesRange33 pricesRange34)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange35 pricesRange36) (SpaceCensus.CensusTable.join pricesRange37 pricesRange38)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange39 (SpaceCensus.CensusTable.join pricesRange40 pricesRange41)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange42 pricesRange43) (SpaceCensus.CensusTable.join pricesRange44 pricesRange45))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange46 (SpaceCensus.CensusTable.join pricesRange47 pricesRange48)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange49 pricesRange50) (SpaceCensus.CensusTable.join pricesRange51 pricesRange52))))))

private theorem allMoves : Holds moveAndRange 71053 71686 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 (SpaceCensus.CensusTable.join movesRange3 movesRange4))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange5 movesRange6) (SpaceCensus.CensusTable.join movesRange7 (SpaceCensus.CensusTable.join movesRange8 movesRange9))))

private theorem localChecks (id : ℕ) (_ : address 437 id < 116067)
    (h : address 437 id < RankThreeLowData.upper 437) :
    moveTest (address 437 id) = true ∧
      let t := target (flat (address 437 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 437 id = address 437 0 + id := by simp only [address, Nat.add_zero]
  have lo : 71053 ≤ address 437 id := by rw [eq, start]; omega
  have hi : address 437 id < 71686 := by rwa [← stop]
  have paid := allMoves (address 437 id) lo hi
  change (moveTest (address 437 id) && decide
    (25708 ≤ target (flat (address 437 id)) ∧ target (flat (address 437 id)) < 26341)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked437Local : Checked (Archive.basis 3 437) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row437.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 437 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal437
    (row437.sound (by decide) tags437 terminal437 replay437) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index437.hits (RankThreeLowData.stars 437) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index437.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 437 localChecks id ordered f high


#print axioms checked437Local

end Levine.RankThreeLowCharts.Chart437
