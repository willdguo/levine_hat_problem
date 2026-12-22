import Levine.RankThreeLowCharts.Chart41SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart41SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart41SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart41SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart41SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart41SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart41SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart41SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart41SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart41SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart41SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart41SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart41SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart41SharedShards.Moves013
import Levine.RankThreeLowCharts.Chart41SharedShards.Moves014
import Levine.RankThreeLowCharts.Chart41SharedShards.Moves015
import Levine.RankThreeLowCharts.Chart41SharedShards.Moves016
import Levine.RankThreeLowCharts.Chart41SharedShards.Moves017
import Levine.RankThreeLowCharts.Chart41SharedShards.Moves018
import Levine.RankThreeLowCharts.Chart41SharedShards.Moves019
import Levine.RankThreeLowCharts.Chart41SharedShards.Moves020
import Levine.RankThreeLowCharts.Chart41SharedShards.Moves021
import Levine.RankThreeLowCharts.Chart41SharedShards.Moves022
import Levine.RankThreeLowCharts.Chart41SharedShards.Moves023
import Levine.RankThreeLowCharts.Chart41SharedShards.Moves024
import Levine.RankThreeLowCharts.Chart41SharedShards.Moves025
import Levine.RankThreeLowCharts.Chart41SharedShards.Moves026
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0041

namespace Levine.RankThreeLowCharts.Chart41
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 41 0 = 18867 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 41 = 19083 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 18867 ≤ a) (hi : a < 19083) :
    CheckedAddress a := by
  by_cases h13 : a < 18971
  · by_cases h6 : a < 18915
    · by_cases h3 : a < 18891
      · by_cases h1 : a < 18875
        · exact moves0 _ (by omega) (by omega)
        · by_cases h2 : a < 18883
          · exact moves1 _ (by omega) (by omega)
          · exact moves2 _ (by omega) (by omega)
      · by_cases h4 : a < 18899
        · exact moves3 _ (by omega) (by omega)
        · by_cases h5 : a < 18907
          · exact moves4 _ (by omega) (by omega)
          · exact moves5 _ (by omega) (by omega)
    · by_cases h9 : a < 18939
      · by_cases h7 : a < 18923
        · exact moves6 _ (by omega) (by omega)
        · by_cases h8 : a < 18931
          · exact moves7 _ (by omega) (by omega)
          · exact moves8 _ (by omega) (by omega)
      · by_cases h11 : a < 18955
        · by_cases h10 : a < 18947
          · exact moves9 _ (by omega) (by omega)
          · exact moves10 _ (by omega) (by omega)
        · by_cases h12 : a < 18963
          · exact moves11 _ (by omega) (by omega)
          · exact moves12 _ (by omega) (by omega)
  · by_cases h20 : a < 19027
    · by_cases h16 : a < 18995
      · by_cases h14 : a < 18979
        · exact moves13 _ (by omega) (by omega)
        · by_cases h15 : a < 18987
          · exact moves14 _ (by omega) (by omega)
          · exact moves15 _ (by omega) (by omega)
      · by_cases h18 : a < 19011
        · by_cases h17 : a < 19003
          · exact moves16 _ (by omega) (by omega)
          · exact moves17 _ (by omega) (by omega)
        · by_cases h19 : a < 19019
          · exact moves18 _ (by omega) (by omega)
          · exact moves19 _ (by omega) (by omega)
    · by_cases h23 : a < 19051
      · by_cases h21 : a < 19035
        · exact moves20 _ (by omega) (by omega)
        · by_cases h22 : a < 19043
          · exact moves21 _ (by omega) (by omega)
          · exact moves22 _ (by omega) (by omega)
      · by_cases h25 : a < 19067
        · by_cases h24 : a < 19059
          · exact moves23 _ (by omega) (by omega)
          · exact moves24 _ (by omega) (by omega)
        · by_cases h26 : a < 19075
          · exact moves25 _ (by omega) (by omega)
          · exact moves26 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 41 id < 116067)
    (h : address 41 id < RankThreeLowData.upper 41) :
    CheckedAddress (address 41 id) := by
  have eq : address 41 id = address 41 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked41Local : Checked (Archive.basis 3 41) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row41.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 41 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal41
    (row41.sound (by decide) tags41 terminal41 replay41) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index41.hits (RankThreeLowData.stars 41) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index41.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 41 localChecks id ordered f high


#print axioms checked41Local

end Levine.RankThreeLowCharts.Chart41
