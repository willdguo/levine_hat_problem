import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart436SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart436SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart436SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart436SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart436SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart436SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart436SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart436SharedShards.PricesGroup007
import Levine.RankThreeLowCharts.Chart436SharedShards.PricesGroup008
import Levine.RankThreeLowCharts.Chart436SharedShards.PricesGroup009
import Levine.RankThreeLowCharts.Chart436SharedShards.PricesGroup010
import Levine.RankThreeLowCharts.Chart436SharedShards.PricesGroup011
import Levine.RankThreeLowCharts.Chart436SharedShards.PricesGroup012
import Levine.RankThreeLowCharts.Chart436SharedShards.PricesGroup013
import Levine.RankThreeLowCharts.Chart436SharedShards.PricesGroup014
import Levine.RankThreeLowCharts.Chart436SharedShards.PricesGroup015
import Levine.RankThreeLowCharts.Chart436SharedShards.PricesGroup016
import Levine.RankThreeLowCharts.Chart436SharedShards.PricesGroup017
import Levine.RankThreeLowCharts.Chart436SharedShards.PricesGroup018
import Levine.RankThreeLowCharts.Chart436SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart436SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Chart436SharedShards.MovesGroup002
import Levine.RankThreeLowCharts.Replay0436

namespace Levine.RankThreeLowCharts.Chart436
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 436 0 = 70386 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 436 = 71053 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 25041 25708 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 (SpaceCensus.CensusTable.join pricesRange1 pricesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange3 pricesRange4) (SpaceCensus.CensusTable.join pricesRange5 pricesRange6))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange7 (SpaceCensus.CensusTable.join pricesRange8 pricesRange9)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange10 pricesRange11) (SpaceCensus.CensusTable.join pricesRange12 pricesRange13)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange14 (SpaceCensus.CensusTable.join pricesRange15 pricesRange16)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange17 pricesRange18) (SpaceCensus.CensusTable.join pricesRange19 pricesRange20))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange21 (SpaceCensus.CensusTable.join pricesRange22 pricesRange23)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange24 pricesRange25) (SpaceCensus.CensusTable.join pricesRange26 pricesRange27))))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange28 (SpaceCensus.CensusTable.join pricesRange29 pricesRange30)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange31 pricesRange32) (SpaceCensus.CensusTable.join pricesRange33 pricesRange34))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange35 (SpaceCensus.CensusTable.join pricesRange36 pricesRange37)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange38 pricesRange39) (SpaceCensus.CensusTable.join pricesRange40 pricesRange41)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange42 (SpaceCensus.CensusTable.join pricesRange43 pricesRange44)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange45 pricesRange46) (SpaceCensus.CensusTable.join pricesRange47 pricesRange48))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange49 (SpaceCensus.CensusTable.join pricesRange50 pricesRange51)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange52 pricesRange53) (SpaceCensus.CensusTable.join pricesRange54 pricesRange55))))))

private theorem allMoves : Holds moveAndRange 70386 71053 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 movesRange1) (SpaceCensus.CensusTable.join movesRange2 (SpaceCensus.CensusTable.join movesRange3 movesRange4))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange5 (SpaceCensus.CensusTable.join movesRange6 movesRange7)) (SpaceCensus.CensusTable.join movesRange8 (SpaceCensus.CensusTable.join movesRange9 movesRange10))))

private theorem localChecks (id : ℕ) (_ : address 436 id < 116067)
    (h : address 436 id < RankThreeLowData.upper 436) :
    moveTest (address 436 id) = true ∧
      let t := target (flat (address 436 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 436 id = address 436 0 + id := by simp only [address, Nat.add_zero]
  have lo : 70386 ≤ address 436 id := by rw [eq, start]; omega
  have hi : address 436 id < 71053 := by rwa [← stop]
  have paid := allMoves (address 436 id) lo hi
  change (moveTest (address 436 id) && decide
    (25041 ≤ target (flat (address 436 id)) ∧ target (flat (address 436 id)) < 25708)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked436Local : Checked (Archive.basis 3 436) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row436.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 436 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal436
    (row436.sound (by decide) tags436 terminal436 replay436) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index436.hits (RankThreeLowData.stars 436) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index436.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 436 localChecks id ordered f high


#print axioms checked436Local

end Levine.RankThreeLowCharts.Chart436
