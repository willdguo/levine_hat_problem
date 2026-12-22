import Levine.RankThreeLowCharts.Chart245SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart245SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart245SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart245SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart245SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart245SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart245SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart245SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart245SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart245SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart245SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart245SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart245SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart245SharedShards.Moves013
import Levine.RankThreeLowCharts.Chart245SharedShards.Moves014
import Levine.RankThreeLowCharts.Chart245SharedShards.Moves015
import Levine.RankThreeLowCharts.Chart245SharedShards.Moves016
import Levine.RankThreeLowCharts.Chart245SharedShards.Moves017
import Levine.RankThreeLowCharts.Chart245SharedShards.Moves018
import Levine.RankThreeLowCharts.Chart245SharedShards.Moves019
import Levine.RankThreeLowCharts.Chart245SharedShards.Moves020
import Levine.RankThreeLowCharts.Chart245SharedShards.Moves021
import Levine.RankThreeLowCharts.Chart245SharedShards.Moves022
import Levine.RankThreeLowCharts.Chart245SharedShards.Moves023
import Levine.RankThreeLowCharts.Chart245SharedShards.Moves024
import Levine.RankThreeLowCharts.Chart245SharedShards.Moves025
import Levine.RankThreeLowCharts.Chart245SharedShards.Moves026
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0245

namespace Levine.RankThreeLowCharts.Chart245
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 245 0 = 50027 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 245 = 50243 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 50027 ≤ a) (hi : a < 50243) :
    CheckedAddress a := by
  by_cases h13 : a < 50131
  · by_cases h6 : a < 50075
    · by_cases h3 : a < 50051
      · by_cases h1 : a < 50035
        · exact moves0 _ (by omega) (by omega)
        · by_cases h2 : a < 50043
          · exact moves1 _ (by omega) (by omega)
          · exact moves2 _ (by omega) (by omega)
      · by_cases h4 : a < 50059
        · exact moves3 _ (by omega) (by omega)
        · by_cases h5 : a < 50067
          · exact moves4 _ (by omega) (by omega)
          · exact moves5 _ (by omega) (by omega)
    · by_cases h9 : a < 50099
      · by_cases h7 : a < 50083
        · exact moves6 _ (by omega) (by omega)
        · by_cases h8 : a < 50091
          · exact moves7 _ (by omega) (by omega)
          · exact moves8 _ (by omega) (by omega)
      · by_cases h11 : a < 50115
        · by_cases h10 : a < 50107
          · exact moves9 _ (by omega) (by omega)
          · exact moves10 _ (by omega) (by omega)
        · by_cases h12 : a < 50123
          · exact moves11 _ (by omega) (by omega)
          · exact moves12 _ (by omega) (by omega)
  · by_cases h20 : a < 50187
    · by_cases h16 : a < 50155
      · by_cases h14 : a < 50139
        · exact moves13 _ (by omega) (by omega)
        · by_cases h15 : a < 50147
          · exact moves14 _ (by omega) (by omega)
          · exact moves15 _ (by omega) (by omega)
      · by_cases h18 : a < 50171
        · by_cases h17 : a < 50163
          · exact moves16 _ (by omega) (by omega)
          · exact moves17 _ (by omega) (by omega)
        · by_cases h19 : a < 50179
          · exact moves18 _ (by omega) (by omega)
          · exact moves19 _ (by omega) (by omega)
    · by_cases h23 : a < 50211
      · by_cases h21 : a < 50195
        · exact moves20 _ (by omega) (by omega)
        · by_cases h22 : a < 50203
          · exact moves21 _ (by omega) (by omega)
          · exact moves22 _ (by omega) (by omega)
      · by_cases h25 : a < 50227
        · by_cases h24 : a < 50219
          · exact moves23 _ (by omega) (by omega)
          · exact moves24 _ (by omega) (by omega)
        · by_cases h26 : a < 50235
          · exact moves25 _ (by omega) (by omega)
          · exact moves26 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 245 id < 116067)
    (h : address 245 id < RankThreeLowData.upper 245) :
    CheckedAddress (address 245 id) := by
  have eq : address 245 id = address 245 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked245Local : Checked (Archive.basis 3 245) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row245.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 245 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal245
    (row245.sound (by decide) tags245 terminal245 replay245) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index245.hits (RankThreeLowData.stars 245) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index245.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 245 localChecks id ordered f high


#print axioms checked245Local

end Levine.RankThreeLowCharts.Chart245
