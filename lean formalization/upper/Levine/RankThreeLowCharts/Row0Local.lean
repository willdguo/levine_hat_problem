import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart0SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart0SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart0SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart0SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart0SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart0SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Chart0SharedShards.MovesGroup002
import Levine.RankThreeLowCharts.Chart0SharedShards.MovesGroup003
import Levine.RankThreeLowCharts.Chart0SharedShards.MovesGroup004
import Levine.RankThreeLowCharts.Chart0SharedShards.MovesGroup005
import Levine.RankThreeLowCharts.Chart0SharedShards.MovesGroup006
import Levine.RankThreeLowCharts.Chart0SharedShards.MovesGroup007
import Levine.RankThreeLowCharts.Chart0SharedShards.MovesGroup008
import Levine.RankThreeLowCharts.Chart0SharedShards.MovesGroup009
import Levine.RankThreeLowCharts.Chart0SharedShards.MovesGroup010
import Levine.RankThreeLowCharts.Chart0SharedShards.MovesGroup011
import Levine.RankThreeLowCharts.Chart0SharedShards.MovesGroup012
import Levine.RankThreeLowCharts.Chart0SharedShards.MovesGroup013
import Levine.RankThreeLowCharts.Chart0SharedShards.MovesGroup014
import Levine.RankThreeLowCharts.Chart0SharedShards.MovesGroup015
import Levine.RankThreeLowCharts.Chart0SharedShards.MovesGroup016
import Levine.RankThreeLowCharts.Chart0SharedShards.MovesGroup017
import Levine.RankThreeLowCharts.Chart0SharedShards.MovesGroup018
import Levine.RankThreeLowCharts.Chart0SharedShards.MovesGroup019
import Levine.RankThreeLowCharts.Chart0SharedShards.MovesGroup020
import Levine.RankThreeLowCharts.Chart0SharedShards.MovesGroup021
import Levine.RankThreeLowCharts.Chart0SharedShards.MovesGroup022
import Levine.RankThreeLowCharts.Chart0SharedShards.MovesGroup023
import Levine.RankThreeLowCharts.Chart0SharedShards.MovesGroup024
import Levine.RankThreeLowCharts.Chart0SharedShards.MovesGroup025
import Levine.RankThreeLowCharts.Replay0000

namespace Levine.RankThreeLowCharts.Chart0
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 0 0 = 0 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 0 = 6485 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 0 126 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 (SpaceCensus.CensusTable.join pricesRange3 pricesRange4))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange5 (SpaceCensus.CensusTable.join pricesRange6 pricesRange7)) (SpaceCensus.CensusTable.join pricesRange8 (SpaceCensus.CensusTable.join pricesRange9 pricesRange10))))

private theorem allMoves : Holds moveAndRange 0 6485 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join movesRange3 (SpaceCensus.CensusTable.join movesRange4 movesRange5))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange6 (SpaceCensus.CensusTable.join movesRange7 movesRange8)) (SpaceCensus.CensusTable.join movesRange9 (SpaceCensus.CensusTable.join movesRange10 movesRange11)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange12 (SpaceCensus.CensusTable.join movesRange13 movesRange14)) (SpaceCensus.CensusTable.join movesRange15 (SpaceCensus.CensusTable.join movesRange16 movesRange17))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange18 (SpaceCensus.CensusTable.join movesRange19 movesRange20)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange21 movesRange22) (SpaceCensus.CensusTable.join movesRange23 movesRange24))))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange25 (SpaceCensus.CensusTable.join movesRange26 movesRange27)) (SpaceCensus.CensusTable.join movesRange28 (SpaceCensus.CensusTable.join movesRange29 movesRange30))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange31 (SpaceCensus.CensusTable.join movesRange32 movesRange33)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange34 movesRange35) (SpaceCensus.CensusTable.join movesRange36 movesRange37)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange38 (SpaceCensus.CensusTable.join movesRange39 movesRange40)) (SpaceCensus.CensusTable.join movesRange41 (SpaceCensus.CensusTable.join movesRange42 movesRange43))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange44 (SpaceCensus.CensusTable.join movesRange45 movesRange46)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange47 movesRange48) (SpaceCensus.CensusTable.join movesRange49 movesRange50)))))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange51 (SpaceCensus.CensusTable.join movesRange52 movesRange53)) (SpaceCensus.CensusTable.join movesRange54 (SpaceCensus.CensusTable.join movesRange55 movesRange56))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange57 (SpaceCensus.CensusTable.join movesRange58 movesRange59)) (SpaceCensus.CensusTable.join movesRange60 (SpaceCensus.CensusTable.join movesRange61 movesRange62)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange63 (SpaceCensus.CensusTable.join movesRange64 movesRange65)) (SpaceCensus.CensusTable.join movesRange66 (SpaceCensus.CensusTable.join movesRange67 movesRange68))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange69 (SpaceCensus.CensusTable.join movesRange70 movesRange71)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange72 movesRange73) (SpaceCensus.CensusTable.join movesRange74 movesRange75))))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange76 (SpaceCensus.CensusTable.join movesRange77 movesRange78)) (SpaceCensus.CensusTable.join movesRange79 (SpaceCensus.CensusTable.join movesRange80 movesRange81))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange82 (SpaceCensus.CensusTable.join movesRange83 movesRange84)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange85 movesRange86) (SpaceCensus.CensusTable.join movesRange87 movesRange88)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange89 (SpaceCensus.CensusTable.join movesRange90 movesRange91)) (SpaceCensus.CensusTable.join movesRange92 (SpaceCensus.CensusTable.join movesRange93 movesRange94))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange95 (SpaceCensus.CensusTable.join movesRange96 movesRange97)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange98 movesRange99) (SpaceCensus.CensusTable.join movesRange100 movesRange101)))))))

private theorem localChecks (id : ℕ) (_ : address 0 id < 116067)
    (h : address 0 id < RankThreeLowData.upper 0) :
    moveTest (address 0 id) = true ∧
      let t := target (flat (address 0 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 0 id = address 0 0 + id := by simp only [address, Nat.add_zero]
  have lo : 0 ≤ address 0 id := by rw [eq, start]; omega
  have hi : address 0 id < 6485 := by rwa [← stop]
  have paid := allMoves (address 0 id) lo hi
  change (moveTest (address 0 id) && decide
    (0 ≤ target (flat (address 0 id)) ∧ target (flat (address 0 id)) < 126)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked0Local : Checked (Archive.basis 3 0) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row0.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 0 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal0
    (row0.sound (by decide) tags0 terminal0 replay0) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index0.hits (RankThreeLowData.stars 0) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index0.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 0 localChecks id ordered f high


#print axioms checked0Local

end Levine.RankThreeLowCharts.Chart0
