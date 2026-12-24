import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Chart182SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart182SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart182SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart182SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart182SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart182SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart182SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart182SharedShards.PricesGroup007
import Levine.RankThreeLowCharts.Chart182SharedShards.PricesGroup008
import Levine.RankThreeLowCharts.Chart182SharedShards.PricesGroup009
import Levine.RankThreeLowCharts.Chart182SharedShards.PricesGroup010
import Levine.RankThreeLowCharts.Chart182SharedShards.PricesGroup011
import Levine.RankThreeLowCharts.Chart182SharedShards.PricesGroup012
import Levine.RankThreeLowCharts.Chart182SharedShards.PricesGroup013
import Levine.RankThreeLowCharts.Chart182SharedShards.PricesGroup014
import Levine.RankThreeLowCharts.Chart182SharedShards.PricesGroup015
import Levine.RankThreeLowCharts.Chart182SharedShards.PricesGroup016
import Levine.RankThreeLowCharts.Chart182SharedShards.PricesGroup017
import Levine.RankThreeLowCharts.Chart182SharedShards.PricesGroup018
import Levine.RankThreeLowCharts.Chart182SharedShards.PricesGroup019
import Levine.RankThreeLowCharts.Chart182SharedShards.PricesGroup020
import Levine.RankThreeLowCharts.Chart182SharedShards.PricesGroup021
import Levine.RankThreeLowCharts.Chart182SharedShards.PricesGroup022
import Levine.RankThreeLowCharts.Chart182SharedShards.PricesGroup023
import Levine.RankThreeLowCharts.Chart182SharedShards.PricesGroup024
import Levine.RankThreeLowCharts.Chart182SharedShards.PricesGroup025
import Levine.RankThreeLowCharts.Chart182SharedShards.PricesGroup026
import Levine.RankThreeLowCharts.Chart182SharedShards.MovesGroup000
import Levine.RankThreeLowCharts.Chart182SharedShards.MovesGroup001
import Levine.RankThreeLowCharts.Chart182SharedShards.MovesGroup002
import Levine.RankThreeLowCharts.Chart182SharedShards.MovesGroup003
import Levine.RankThreeLowCharts.Replay0182

namespace Levine.RankThreeLowCharts.Chart182
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 182 0 = 41761 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 182 = 42717 := of_decide_eq_true (by kernel_check_true)

private theorem allPrices : Holds RankThreeCachedPrices.test 14170 15126 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange0 pricesRange1) (SpaceCensus.CensusTable.join pricesRange2 (SpaceCensus.CensusTable.join pricesRange3 pricesRange4))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange5 pricesRange6) (SpaceCensus.CensusTable.join pricesRange7 (SpaceCensus.CensusTable.join pricesRange8 pricesRange9)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange10 pricesRange11) (SpaceCensus.CensusTable.join pricesRange12 (SpaceCensus.CensusTable.join pricesRange13 pricesRange14))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange15 pricesRange16) (SpaceCensus.CensusTable.join pricesRange17 (SpaceCensus.CensusTable.join pricesRange18 pricesRange19))))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange20 pricesRange21) (SpaceCensus.CensusTable.join pricesRange22 (SpaceCensus.CensusTable.join pricesRange23 pricesRange24))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange25 pricesRange26) (SpaceCensus.CensusTable.join pricesRange27 (SpaceCensus.CensusTable.join pricesRange28 pricesRange29)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange30 pricesRange31) (SpaceCensus.CensusTable.join pricesRange32 (SpaceCensus.CensusTable.join pricesRange33 pricesRange34))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange35 pricesRange36) (SpaceCensus.CensusTable.join pricesRange37 (SpaceCensus.CensusTable.join pricesRange38 pricesRange39)))))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange40 pricesRange41) (SpaceCensus.CensusTable.join pricesRange42 (SpaceCensus.CensusTable.join pricesRange43 pricesRange44))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange45 pricesRange46) (SpaceCensus.CensusTable.join pricesRange47 (SpaceCensus.CensusTable.join pricesRange48 pricesRange49)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange50 pricesRange51) (SpaceCensus.CensusTable.join pricesRange52 (SpaceCensus.CensusTable.join pricesRange53 pricesRange54))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange55 pricesRange56) (SpaceCensus.CensusTable.join pricesRange57 (SpaceCensus.CensusTable.join pricesRange58 pricesRange59))))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange60 pricesRange61) (SpaceCensus.CensusTable.join pricesRange62 (SpaceCensus.CensusTable.join pricesRange63 pricesRange64))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange65 pricesRange66) (SpaceCensus.CensusTable.join pricesRange67 (SpaceCensus.CensusTable.join pricesRange68 pricesRange69)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange70 pricesRange71) (SpaceCensus.CensusTable.join pricesRange72 (SpaceCensus.CensusTable.join pricesRange73 pricesRange74))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join pricesRange75 pricesRange76) (SpaceCensus.CensusTable.join pricesRange77 (SpaceCensus.CensusTable.join pricesRange78 pricesRange79)))))))

private theorem allMoves : Holds moveAndRange 41761 42717 :=
  (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange0 (SpaceCensus.CensusTable.join movesRange1 movesRange2)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange3 movesRange4) (SpaceCensus.CensusTable.join movesRange5 movesRange6))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange7 movesRange8) (SpaceCensus.CensusTable.join movesRange9 movesRange10)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join movesRange11 movesRange12) (SpaceCensus.CensusTable.join movesRange13 movesRange14))))

private theorem localChecks (id : ℕ) (_ : address 182 id < 116067)
    (h : address 182 id < RankThreeLowData.upper 182) :
    moveTest (address 182 id) = true ∧
      let t := target (flat (address 182 id))
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 182 id = address 182 0 + id := by simp only [address, Nat.add_zero]
  have lo : 41761 ≤ address 182 id := by rw [eq, start]; omega
  have hi : address 182 id < 42717 := by rwa [← stop]
  have paid := allMoves (address 182 id) lo hi
  change (moveTest (address 182 id) && decide
    (14170 ≤ target (flat (address 182 id)) ∧ target (flat (address 182 id)) < 15126)) = true at paid
  obtain ⟨move, limits⟩ := Bool.and_eq_true_iff.mp paid
  have bounds := of_decide_eq_true limits
  exact ⟨move, RankThreeCachedPrices.sound _ (allPrices _ bounds.1 bounds.2)⟩

theorem checked182Local : Checked (Archive.basis 3 182) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row182.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 182 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal182
    (row182.sound (by decide) tags182 terminal182 replay182) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index182.hits (RankThreeLowData.stars 182) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index182.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 182 localChecks id ordered f high


#print axioms checked182Local

end Levine.RankThreeLowCharts.Chart182
