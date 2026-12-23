import Levine.RankThreeLowCharts.Chart286SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart286SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart286SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart286SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart286SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart286SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart286SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart286SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart286SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart286SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart286SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart286SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart286SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart286SharedShards.Moves013
import Levine.RankThreeLowCharts.Chart286SharedShards.Moves014
import Levine.RankThreeLowCharts.Chart286SharedShards.Moves015
import Levine.RankThreeLowCharts.Chart286SharedShards.Moves016
import Levine.RankThreeLowCharts.Chart286SharedShards.Moves017
import Levine.RankThreeLowCharts.Chart286SharedShards.Moves018
import Levine.RankThreeLowCharts.Chart286SharedShards.Moves019
import Levine.RankThreeLowCharts.Chart286SharedShards.Moves020
import Levine.RankThreeLowCharts.Chart286SharedShards.Moves021
import Levine.RankThreeLowCharts.Chart286SharedShards.Moves022
import Levine.RankThreeLowCharts.Chart286SharedShards.Moves023
import Levine.RankThreeLowCharts.Chart286SharedShards.Moves024
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0286

namespace Levine.RankThreeLowCharts.Chart286
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 286 0 = 57473 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 286 = 57873 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 57473 ≤ a) (hi : a < 57873) :
    CheckedAddress a := by
  by_cases h12 : a < 57665
  · by_cases h6 : a < 57569
    · by_cases h3 : a < 57521
      · by_cases h1 : a < 57489
        · exact moves0 _ (by omega) (by omega)
        · by_cases h2 : a < 57505
          · exact moves1 _ (by omega) (by omega)
          · exact moves2 _ (by omega) (by omega)
      · by_cases h4 : a < 57537
        · exact moves3 _ (by omega) (by omega)
        · by_cases h5 : a < 57553
          · exact moves4 _ (by omega) (by omega)
          · exact moves5 _ (by omega) (by omega)
    · by_cases h9 : a < 57617
      · by_cases h7 : a < 57585
        · exact moves6 _ (by omega) (by omega)
        · by_cases h8 : a < 57601
          · exact moves7 _ (by omega) (by omega)
          · exact moves8 _ (by omega) (by omega)
      · by_cases h10 : a < 57633
        · exact moves9 _ (by omega) (by omega)
        · by_cases h11 : a < 57649
          · exact moves10 _ (by omega) (by omega)
          · exact moves11 _ (by omega) (by omega)
  · by_cases h18 : a < 57761
    · by_cases h15 : a < 57713
      · by_cases h13 : a < 57681
        · exact moves12 _ (by omega) (by omega)
        · by_cases h14 : a < 57697
          · exact moves13 _ (by omega) (by omega)
          · exact moves14 _ (by omega) (by omega)
      · by_cases h16 : a < 57729
        · exact moves15 _ (by omega) (by omega)
        · by_cases h17 : a < 57745
          · exact moves16 _ (by omega) (by omega)
          · exact moves17 _ (by omega) (by omega)
    · by_cases h21 : a < 57809
      · by_cases h19 : a < 57777
        · exact moves18 _ (by omega) (by omega)
        · by_cases h20 : a < 57793
          · exact moves19 _ (by omega) (by omega)
          · exact moves20 _ (by omega) (by omega)
      · by_cases h23 : a < 57841
        · by_cases h22 : a < 57825
          · exact moves21 _ (by omega) (by omega)
          · exact moves22 _ (by omega) (by omega)
        · by_cases h24 : a < 57857
          · exact moves23 _ (by omega) (by omega)
          · exact moves24 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 286 id < 116067)
    (h : address 286 id < RankThreeLowData.upper 286) :
    CheckedAddress (address 286 id) := by
  have eq : address 286 id = address 286 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked286Local : Checked (Archive.basis 3 286) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row286.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 286 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal286
    (row286.sound (by decide) tags286 terminal286 replay286) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index286.hits (RankThreeLowData.stars 286) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index286.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 286 localChecks id ordered f high


#print axioms checked286Local

end Levine.RankThreeLowCharts.Chart286
