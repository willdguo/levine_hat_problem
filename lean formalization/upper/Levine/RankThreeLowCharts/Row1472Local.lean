import Levine.RankThreeLowCharts.Chart1472SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart1472SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart1472SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart1472SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart1472SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart1472SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart1472SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart1472SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart1472SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart1472SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart1472SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart1472SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart1472SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart1472SharedShards.Moves013
import Levine.RankThreeLowCharts.Chart1472SharedShards.Moves014
import Levine.RankThreeLowCharts.Chart1472SharedShards.Moves015
import Levine.RankThreeLowCharts.Chart1472SharedShards.Moves016
import Levine.RankThreeLowCharts.Chart1472SharedShards.Moves017
import Levine.RankThreeLowCharts.Chart1472SharedShards.Moves018
import Levine.RankThreeLowCharts.Chart1472SharedShards.Moves019
import Levine.RankThreeLowCharts.Chart1472SharedShards.Moves020
import Levine.RankThreeLowCharts.Chart1472SharedShards.Moves021
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay1472

namespace Levine.RankThreeLowCharts.Chart1472
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 1472 0 = 114739 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1472 = 115087 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 114739 ≤ a) (hi : a < 115087) :
    CheckedAddress a := by
  by_cases h11 : a < 114915
  · by_cases h5 : a < 114819
    · by_cases h2 : a < 114771
      · by_cases h1 : a < 114755
        · exact moves0 _ (by omega) (by omega)
        · exact moves1 _ (by omega) (by omega)
      · by_cases h3 : a < 114787
        · exact moves2 _ (by omega) (by omega)
        · by_cases h4 : a < 114803
          · exact moves3 _ (by omega) (by omega)
          · exact moves4 _ (by omega) (by omega)
    · by_cases h8 : a < 114867
      · by_cases h6 : a < 114835
        · exact moves5 _ (by omega) (by omega)
        · by_cases h7 : a < 114851
          · exact moves6 _ (by omega) (by omega)
          · exact moves7 _ (by omega) (by omega)
      · by_cases h9 : a < 114883
        · exact moves8 _ (by omega) (by omega)
        · by_cases h10 : a < 114899
          · exact moves9 _ (by omega) (by omega)
          · exact moves10 _ (by omega) (by omega)
  · by_cases h16 : a < 114995
    · by_cases h13 : a < 114947
      · by_cases h12 : a < 114931
        · exact moves11 _ (by omega) (by omega)
        · exact moves12 _ (by omega) (by omega)
      · by_cases h14 : a < 114963
        · exact moves13 _ (by omega) (by omega)
        · by_cases h15 : a < 114979
          · exact moves14 _ (by omega) (by omega)
          · exact moves15 _ (by omega) (by omega)
    · by_cases h19 : a < 115043
      · by_cases h17 : a < 115011
        · exact moves16 _ (by omega) (by omega)
        · by_cases h18 : a < 115027
          · exact moves17 _ (by omega) (by omega)
          · exact moves18 _ (by omega) (by omega)
      · by_cases h20 : a < 115059
        · exact moves19 _ (by omega) (by omega)
        · by_cases h21 : a < 115075
          · exact moves20 _ (by omega) (by omega)
          · exact moves21 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 1472 id < 116067)
    (h : address 1472 id < RankThreeLowData.upper 1472) :
    CheckedAddress (address 1472 id) := by
  have eq : address 1472 id = address 1472 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked1472Local : Checked (Archive.basis 3 1472) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1472.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1472 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1472
    (row1472.sound (by decide) tags1472 terminal1472 replay1472) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1472.hits (RankThreeLowData.stars 1472) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1472.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 1472 localChecks id ordered f high


#print axioms checked1472Local

end Levine.RankThreeLowCharts.Chart1472
