import Levine.RankThreeLowCharts.Chart6SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart6SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart6SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart6SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart6SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart6SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart6SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart6SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart6SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart6SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart6SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart6SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart6SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart6SharedShards.Moves013
import Levine.RankThreeLowCharts.Chart6SharedShards.Moves014
import Levine.RankThreeLowCharts.Chart6SharedShards.Moves015
import Levine.RankThreeLowCharts.Chart6SharedShards.Moves016
import Levine.RankThreeLowCharts.Chart6SharedShards.Moves017
import Levine.RankThreeLowCharts.Chart6SharedShards.Moves018
import Levine.RankThreeLowCharts.Chart6SharedShards.Moves019
import Levine.RankThreeLowCharts.Chart6SharedShards.Moves020
import Levine.RankThreeLowCharts.Chart6SharedShards.Moves021
import Levine.RankThreeLowCharts.Chart6SharedShards.Moves022
import Levine.RankThreeLowCharts.Chart6SharedShards.Moves023
import Levine.RankThreeLowCharts.Chart6SharedShards.Moves024
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0006

namespace Levine.RankThreeLowCharts.Chart6
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 6 0 = 11054 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 6 = 11250 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 11054 ≤ a) (hi : a < 11250) :
    CheckedAddress a := by
  by_cases h12 : a < 11150
  · by_cases h6 : a < 11102
    · by_cases h3 : a < 11078
      · by_cases h1 : a < 11062
        · exact moves0 _ (by omega) (by omega)
        · by_cases h2 : a < 11070
          · exact moves1 _ (by omega) (by omega)
          · exact moves2 _ (by omega) (by omega)
      · by_cases h4 : a < 11086
        · exact moves3 _ (by omega) (by omega)
        · by_cases h5 : a < 11094
          · exact moves4 _ (by omega) (by omega)
          · exact moves5 _ (by omega) (by omega)
    · by_cases h9 : a < 11126
      · by_cases h7 : a < 11110
        · exact moves6 _ (by omega) (by omega)
        · by_cases h8 : a < 11118
          · exact moves7 _ (by omega) (by omega)
          · exact moves8 _ (by omega) (by omega)
      · by_cases h10 : a < 11134
        · exact moves9 _ (by omega) (by omega)
        · by_cases h11 : a < 11142
          · exact moves10 _ (by omega) (by omega)
          · exact moves11 _ (by omega) (by omega)
  · by_cases h18 : a < 11198
    · by_cases h15 : a < 11174
      · by_cases h13 : a < 11158
        · exact moves12 _ (by omega) (by omega)
        · by_cases h14 : a < 11166
          · exact moves13 _ (by omega) (by omega)
          · exact moves14 _ (by omega) (by omega)
      · by_cases h16 : a < 11182
        · exact moves15 _ (by omega) (by omega)
        · by_cases h17 : a < 11190
          · exact moves16 _ (by omega) (by omega)
          · exact moves17 _ (by omega) (by omega)
    · by_cases h21 : a < 11222
      · by_cases h19 : a < 11206
        · exact moves18 _ (by omega) (by omega)
        · by_cases h20 : a < 11214
          · exact moves19 _ (by omega) (by omega)
          · exact moves20 _ (by omega) (by omega)
      · by_cases h23 : a < 11238
        · by_cases h22 : a < 11230
          · exact moves21 _ (by omega) (by omega)
          · exact moves22 _ (by omega) (by omega)
        · by_cases h24 : a < 11246
          · exact moves23 _ (by omega) (by omega)
          · exact moves24 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 6 id < 116067)
    (h : address 6 id < RankThreeLowData.upper 6) :
    CheckedAddress (address 6 id) := by
  have eq : address 6 id = address 6 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked6Local : Checked (Archive.basis 3 6) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row6.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 6 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal6
    (row6.sound (by decide) tags6 terminal6 replay6) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index6.hits (RankThreeLowData.stars 6) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index6.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 6 localChecks id ordered f high


#print axioms checked6Local

end Levine.RankThreeLowCharts.Chart6
