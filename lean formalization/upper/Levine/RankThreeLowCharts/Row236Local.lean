import Levine.RankThreeLowCharts.Chart236SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart236SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart236SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart236SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart236SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart236SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart236SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart236SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart236SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart236SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart236SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart236SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart236SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart236SharedShards.Moves013
import Levine.RankThreeLowCharts.Chart236SharedShards.Moves014
import Levine.RankThreeLowCharts.Chart236SharedShards.Moves015
import Levine.RankThreeLowCharts.Chart236SharedShards.Moves016
import Levine.RankThreeLowCharts.Chart236SharedShards.Moves017
import Levine.RankThreeLowCharts.Chart236SharedShards.Moves018
import Levine.RankThreeLowCharts.Chart236SharedShards.Moves019
import Levine.RankThreeLowCharts.Chart236SharedShards.Moves020
import Levine.RankThreeLowCharts.Chart236SharedShards.Moves021
import Levine.RankThreeLowCharts.Chart236SharedShards.Moves022
import Levine.RankThreeLowCharts.Chart236SharedShards.Moves023
import Levine.RankThreeLowCharts.Chart236SharedShards.Moves024
import Levine.RankThreeLowCharts.Chart236SharedShards.Moves025
import Levine.RankThreeLowCharts.Chart236SharedShards.Moves026
import Levine.RankThreeLowCharts.Chart236SharedShards.Moves027
import Levine.RankThreeLowCharts.Chart236SharedShards.Moves028
import Levine.RankThreeLowCharts.Chart236SharedShards.Moves029
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0236

namespace Levine.RankThreeLowCharts.Chart236
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 236 0 = 48158 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 236 = 48392 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 48158 ≤ a) (hi : a < 48392) :
    CheckedAddress a := by
  by_cases h15 : a < 48278
  · by_cases h7 : a < 48214
    · by_cases h3 : a < 48182
      · by_cases h1 : a < 48166
        · exact moves0 _ (by omega) (by omega)
        · by_cases h2 : a < 48174
          · exact moves1 _ (by omega) (by omega)
          · exact moves2 _ (by omega) (by omega)
      · by_cases h5 : a < 48198
        · by_cases h4 : a < 48190
          · exact moves3 _ (by omega) (by omega)
          · exact moves4 _ (by omega) (by omega)
        · by_cases h6 : a < 48206
          · exact moves5 _ (by omega) (by omega)
          · exact moves6 _ (by omega) (by omega)
    · by_cases h11 : a < 48246
      · by_cases h9 : a < 48230
        · by_cases h8 : a < 48222
          · exact moves7 _ (by omega) (by omega)
          · exact moves8 _ (by omega) (by omega)
        · by_cases h10 : a < 48238
          · exact moves9 _ (by omega) (by omega)
          · exact moves10 _ (by omega) (by omega)
      · by_cases h13 : a < 48262
        · by_cases h12 : a < 48254
          · exact moves11 _ (by omega) (by omega)
          · exact moves12 _ (by omega) (by omega)
        · by_cases h14 : a < 48270
          · exact moves13 _ (by omega) (by omega)
          · exact moves14 _ (by omega) (by omega)
  · by_cases h22 : a < 48334
    · by_cases h18 : a < 48302
      · by_cases h16 : a < 48286
        · exact moves15 _ (by omega) (by omega)
        · by_cases h17 : a < 48294
          · exact moves16 _ (by omega) (by omega)
          · exact moves17 _ (by omega) (by omega)
      · by_cases h20 : a < 48318
        · by_cases h19 : a < 48310
          · exact moves18 _ (by omega) (by omega)
          · exact moves19 _ (by omega) (by omega)
        · by_cases h21 : a < 48326
          · exact moves20 _ (by omega) (by omega)
          · exact moves21 _ (by omega) (by omega)
    · by_cases h26 : a < 48366
      · by_cases h24 : a < 48350
        · by_cases h23 : a < 48342
          · exact moves22 _ (by omega) (by omega)
          · exact moves23 _ (by omega) (by omega)
        · by_cases h25 : a < 48358
          · exact moves24 _ (by omega) (by omega)
          · exact moves25 _ (by omega) (by omega)
      · by_cases h28 : a < 48382
        · by_cases h27 : a < 48374
          · exact moves26 _ (by omega) (by omega)
          · exact moves27 _ (by omega) (by omega)
        · by_cases h29 : a < 48390
          · exact moves28 _ (by omega) (by omega)
          · exact moves29 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 236 id < 116067)
    (h : address 236 id < RankThreeLowData.upper 236) :
    CheckedAddress (address 236 id) := by
  have eq : address 236 id = address 236 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked236Local : Checked (Archive.basis 3 236) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row236.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 236 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal236
    (row236.sound (by decide) tags236 terminal236 replay236) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index236.hits (RankThreeLowData.stars 236) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index236.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 236 localChecks id ordered f high


#print axioms checked236Local

end Levine.RankThreeLowCharts.Chart236
