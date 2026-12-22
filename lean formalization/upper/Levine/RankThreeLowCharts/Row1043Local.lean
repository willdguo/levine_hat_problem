import Levine.RankThreeLowCharts.Chart1043SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart1043SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart1043SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart1043SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart1043SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart1043SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart1043SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart1043SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart1043SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart1043SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart1043SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart1043SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart1043SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart1043SharedShards.Moves013
import Levine.RankThreeLowCharts.Chart1043SharedShards.Moves014
import Levine.RankThreeLowCharts.Chart1043SharedShards.Moves015
import Levine.RankThreeLowCharts.Chart1043SharedShards.Moves016
import Levine.RankThreeLowCharts.Chart1043SharedShards.Moves017
import Levine.RankThreeLowCharts.Chart1043SharedShards.Moves018
import Levine.RankThreeLowCharts.Chart1043SharedShards.Moves019
import Levine.RankThreeLowCharts.Chart1043SharedShards.Moves020
import Levine.RankThreeLowCharts.Chart1043SharedShards.Moves021
import Levine.RankThreeLowCharts.Chart1043SharedShards.Moves022
import Levine.RankThreeLowCharts.Chart1043SharedShards.Moves023
import Levine.RankThreeLowCharts.Chart1043SharedShards.Moves024
import Levine.RankThreeLowCharts.Chart1043SharedShards.Moves025
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay1043

namespace Levine.RankThreeLowCharts.Chart1043
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 1043 0 = 107043 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1043 = 107251 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 107043 ≤ a) (hi : a < 107251) :
    CheckedAddress a := by
  by_cases h13 : a < 107147
  · by_cases h6 : a < 107091
    · by_cases h3 : a < 107067
      · by_cases h1 : a < 107051
        · exact moves0 _ (by omega) (by omega)
        · by_cases h2 : a < 107059
          · exact moves1 _ (by omega) (by omega)
          · exact moves2 _ (by omega) (by omega)
      · by_cases h4 : a < 107075
        · exact moves3 _ (by omega) (by omega)
        · by_cases h5 : a < 107083
          · exact moves4 _ (by omega) (by omega)
          · exact moves5 _ (by omega) (by omega)
    · by_cases h9 : a < 107115
      · by_cases h7 : a < 107099
        · exact moves6 _ (by omega) (by omega)
        · by_cases h8 : a < 107107
          · exact moves7 _ (by omega) (by omega)
          · exact moves8 _ (by omega) (by omega)
      · by_cases h11 : a < 107131
        · by_cases h10 : a < 107123
          · exact moves9 _ (by omega) (by omega)
          · exact moves10 _ (by omega) (by omega)
        · by_cases h12 : a < 107139
          · exact moves11 _ (by omega) (by omega)
          · exact moves12 _ (by omega) (by omega)
  · by_cases h19 : a < 107195
    · by_cases h16 : a < 107171
      · by_cases h14 : a < 107155
        · exact moves13 _ (by omega) (by omega)
        · by_cases h15 : a < 107163
          · exact moves14 _ (by omega) (by omega)
          · exact moves15 _ (by omega) (by omega)
      · by_cases h17 : a < 107179
        · exact moves16 _ (by omega) (by omega)
        · by_cases h18 : a < 107187
          · exact moves17 _ (by omega) (by omega)
          · exact moves18 _ (by omega) (by omega)
    · by_cases h22 : a < 107219
      · by_cases h20 : a < 107203
        · exact moves19 _ (by omega) (by omega)
        · by_cases h21 : a < 107211
          · exact moves20 _ (by omega) (by omega)
          · exact moves21 _ (by omega) (by omega)
      · by_cases h24 : a < 107235
        · by_cases h23 : a < 107227
          · exact moves22 _ (by omega) (by omega)
          · exact moves23 _ (by omega) (by omega)
        · by_cases h25 : a < 107243
          · exact moves24 _ (by omega) (by omega)
          · exact moves25 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 1043 id < 116067)
    (h : address 1043 id < RankThreeLowData.upper 1043) :
    CheckedAddress (address 1043 id) := by
  have eq : address 1043 id = address 1043 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked1043Local : Checked (Archive.basis 3 1043) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1043.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1043 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1043
    (row1043.sound (by decide) tags1043 terminal1043 replay1043) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1043.hits (RankThreeLowData.stars 1043) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1043.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 1043 localChecks id ordered f high


#print axioms checked1043Local

end Levine.RankThreeLowCharts.Chart1043
