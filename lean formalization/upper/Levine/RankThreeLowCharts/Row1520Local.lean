import Levine.RankThreeLowCharts.Chart1520SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart1520SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart1520SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart1520SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart1520SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart1520SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart1520SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart1520SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart1520SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart1520SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart1520SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart1520SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart1520SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart1520SharedShards.Moves013
import Levine.RankThreeLowCharts.Chart1520SharedShards.Moves014
import Levine.RankThreeLowCharts.Chart1520SharedShards.Moves015
import Levine.RankThreeLowCharts.Chart1520SharedShards.Moves016
import Levine.RankThreeLowCharts.Chart1520SharedShards.Moves017
import Levine.RankThreeLowCharts.Chart1520SharedShards.Moves018
import Levine.RankThreeLowCharts.Chart1520SharedShards.Moves019
import Levine.RankThreeLowCharts.Chart1520SharedShards.Moves020
import Levine.RankThreeLowCharts.Chart1520SharedShards.Moves021
import Levine.RankThreeLowCharts.Chart1520SharedShards.Moves022
import Levine.RankThreeLowCharts.Chart1520SharedShards.Moves023
import Levine.RankThreeLowCharts.Chart1520SharedShards.Moves024
import Levine.RankThreeLowCharts.Chart1520SharedShards.Moves025
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay1520

namespace Levine.RankThreeLowCharts.Chart1520
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 1520 0 = 115863 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1520 = 116067 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 115863 ≤ a) (hi : a < 116067) :
    CheckedAddress a := by
  by_cases h13 : a < 115967
  · by_cases h6 : a < 115911
    · by_cases h3 : a < 115887
      · by_cases h1 : a < 115871
        · exact moves0 _ (by omega) (by omega)
        · by_cases h2 : a < 115879
          · exact moves1 _ (by omega) (by omega)
          · exact moves2 _ (by omega) (by omega)
      · by_cases h4 : a < 115895
        · exact moves3 _ (by omega) (by omega)
        · by_cases h5 : a < 115903
          · exact moves4 _ (by omega) (by omega)
          · exact moves5 _ (by omega) (by omega)
    · by_cases h9 : a < 115935
      · by_cases h7 : a < 115919
        · exact moves6 _ (by omega) (by omega)
        · by_cases h8 : a < 115927
          · exact moves7 _ (by omega) (by omega)
          · exact moves8 _ (by omega) (by omega)
      · by_cases h11 : a < 115951
        · by_cases h10 : a < 115943
          · exact moves9 _ (by omega) (by omega)
          · exact moves10 _ (by omega) (by omega)
        · by_cases h12 : a < 115959
          · exact moves11 _ (by omega) (by omega)
          · exact moves12 _ (by omega) (by omega)
  · by_cases h19 : a < 116015
    · by_cases h16 : a < 115991
      · by_cases h14 : a < 115975
        · exact moves13 _ (by omega) (by omega)
        · by_cases h15 : a < 115983
          · exact moves14 _ (by omega) (by omega)
          · exact moves15 _ (by omega) (by omega)
      · by_cases h17 : a < 115999
        · exact moves16 _ (by omega) (by omega)
        · by_cases h18 : a < 116007
          · exact moves17 _ (by omega) (by omega)
          · exact moves18 _ (by omega) (by omega)
    · by_cases h22 : a < 116039
      · by_cases h20 : a < 116023
        · exact moves19 _ (by omega) (by omega)
        · by_cases h21 : a < 116031
          · exact moves20 _ (by omega) (by omega)
          · exact moves21 _ (by omega) (by omega)
      · by_cases h24 : a < 116055
        · by_cases h23 : a < 116047
          · exact moves22 _ (by omega) (by omega)
          · exact moves23 _ (by omega) (by omega)
        · by_cases h25 : a < 116063
          · exact moves24 _ (by omega) (by omega)
          · exact moves25 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 1520 id < 116067)
    (h : address 1520 id < RankThreeLowData.upper 1520) :
    CheckedAddress (address 1520 id) := by
  have eq : address 1520 id = address 1520 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked1520Local : Checked (Archive.basis 3 1520) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1520.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1520 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1520
    (row1520.sound (by decide) tags1520 terminal1520 replay1520) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1520.hits (RankThreeLowData.stars 1520) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1520.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 1520 localChecks id ordered f high


#print axioms checked1520Local

end Levine.RankThreeLowCharts.Chart1520
