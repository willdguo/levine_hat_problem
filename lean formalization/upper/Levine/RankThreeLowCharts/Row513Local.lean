import Levine.RankThreeLowCharts.Chart513SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart513SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart513SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart513SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart513SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart513SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart513SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart513SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart513SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart513SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart513SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart513SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart513SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart513SharedShards.Moves013
import Levine.RankThreeLowCharts.Chart513SharedShards.Moves014
import Levine.RankThreeLowCharts.Chart513SharedShards.Moves015
import Levine.RankThreeLowCharts.Chart513SharedShards.Moves016
import Levine.RankThreeLowCharts.Chart513SharedShards.Moves017
import Levine.RankThreeLowCharts.Chart513SharedShards.Moves018
import Levine.RankThreeLowCharts.Chart513SharedShards.Moves019
import Levine.RankThreeLowCharts.Chart513SharedShards.Moves020
import Levine.RankThreeLowCharts.Chart513SharedShards.Moves021
import Levine.RankThreeLowCharts.Chart513SharedShards.Moves022
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0513

namespace Levine.RankThreeLowCharts.Chart513
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 513 0 = 80480 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 513 = 80660 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 80480 ≤ a) (hi : a < 80660) :
    CheckedAddress a := by
  by_cases h11 : a < 80568
  · by_cases h5 : a < 80520
    · by_cases h2 : a < 80496
      · by_cases h1 : a < 80488
        · exact moves0 _ (by omega) (by omega)
        · exact moves1 _ (by omega) (by omega)
      · by_cases h3 : a < 80504
        · exact moves2 _ (by omega) (by omega)
        · by_cases h4 : a < 80512
          · exact moves3 _ (by omega) (by omega)
          · exact moves4 _ (by omega) (by omega)
    · by_cases h8 : a < 80544
      · by_cases h6 : a < 80528
        · exact moves5 _ (by omega) (by omega)
        · by_cases h7 : a < 80536
          · exact moves6 _ (by omega) (by omega)
          · exact moves7 _ (by omega) (by omega)
      · by_cases h9 : a < 80552
        · exact moves8 _ (by omega) (by omega)
        · by_cases h10 : a < 80560
          · exact moves9 _ (by omega) (by omega)
          · exact moves10 _ (by omega) (by omega)
  · by_cases h17 : a < 80616
    · by_cases h14 : a < 80592
      · by_cases h12 : a < 80576
        · exact moves11 _ (by omega) (by omega)
        · by_cases h13 : a < 80584
          · exact moves12 _ (by omega) (by omega)
          · exact moves13 _ (by omega) (by omega)
      · by_cases h15 : a < 80600
        · exact moves14 _ (by omega) (by omega)
        · by_cases h16 : a < 80608
          · exact moves15 _ (by omega) (by omega)
          · exact moves16 _ (by omega) (by omega)
    · by_cases h20 : a < 80640
      · by_cases h18 : a < 80624
        · exact moves17 _ (by omega) (by omega)
        · by_cases h19 : a < 80632
          · exact moves18 _ (by omega) (by omega)
          · exact moves19 _ (by omega) (by omega)
      · by_cases h21 : a < 80648
        · exact moves20 _ (by omega) (by omega)
        · by_cases h22 : a < 80656
          · exact moves21 _ (by omega) (by omega)
          · exact moves22 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 513 id < 116067)
    (h : address 513 id < RankThreeLowData.upper 513) :
    CheckedAddress (address 513 id) := by
  have eq : address 513 id = address 513 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked513Local : Checked (Archive.basis 3 513) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row513.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 513 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal513
    (row513.sound (by decide) tags513 terminal513 replay513) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index513.hits (RankThreeLowData.stars 513) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index513.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 513 localChecks id ordered f high


#print axioms checked513Local

end Levine.RankThreeLowCharts.Chart513
