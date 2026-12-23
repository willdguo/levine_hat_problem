import Levine.RankThreeLowCharts.Chart1048SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart1048SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart1048SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart1048SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart1048SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart1048SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart1048SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart1048SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart1048SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart1048SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart1048SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart1048SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart1048SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart1048SharedShards.Moves013
import Levine.RankThreeLowCharts.Chart1048SharedShards.Moves014
import Levine.RankThreeLowCharts.Chart1048SharedShards.Moves015
import Levine.RankThreeLowCharts.Chart1048SharedShards.Moves016
import Levine.RankThreeLowCharts.Chart1048SharedShards.Moves017
import Levine.RankThreeLowCharts.Chart1048SharedShards.Moves018
import Levine.RankThreeLowCharts.Chart1048SharedShards.Moves019
import Levine.RankThreeLowCharts.Chart1048SharedShards.Moves020
import Levine.RankThreeLowCharts.Chart1048SharedShards.Moves021
import Levine.RankThreeLowCharts.Chart1048SharedShards.Moves022
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay1048

namespace Levine.RankThreeLowCharts.Chart1048
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 1048 0 = 107587 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1048 = 107771 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 107587 ≤ a) (hi : a < 107771) :
    CheckedAddress a := by
  by_cases h11 : a < 107675
  · by_cases h5 : a < 107627
    · by_cases h2 : a < 107603
      · by_cases h1 : a < 107595
        · exact moves0 _ (by omega) (by omega)
        · exact moves1 _ (by omega) (by omega)
      · by_cases h3 : a < 107611
        · exact moves2 _ (by omega) (by omega)
        · by_cases h4 : a < 107619
          · exact moves3 _ (by omega) (by omega)
          · exact moves4 _ (by omega) (by omega)
    · by_cases h8 : a < 107651
      · by_cases h6 : a < 107635
        · exact moves5 _ (by omega) (by omega)
        · by_cases h7 : a < 107643
          · exact moves6 _ (by omega) (by omega)
          · exact moves7 _ (by omega) (by omega)
      · by_cases h9 : a < 107659
        · exact moves8 _ (by omega) (by omega)
        · by_cases h10 : a < 107667
          · exact moves9 _ (by omega) (by omega)
          · exact moves10 _ (by omega) (by omega)
  · by_cases h17 : a < 107723
    · by_cases h14 : a < 107699
      · by_cases h12 : a < 107683
        · exact moves11 _ (by omega) (by omega)
        · by_cases h13 : a < 107691
          · exact moves12 _ (by omega) (by omega)
          · exact moves13 _ (by omega) (by omega)
      · by_cases h15 : a < 107707
        · exact moves14 _ (by omega) (by omega)
        · by_cases h16 : a < 107715
          · exact moves15 _ (by omega) (by omega)
          · exact moves16 _ (by omega) (by omega)
    · by_cases h20 : a < 107747
      · by_cases h18 : a < 107731
        · exact moves17 _ (by omega) (by omega)
        · by_cases h19 : a < 107739
          · exact moves18 _ (by omega) (by omega)
          · exact moves19 _ (by omega) (by omega)
      · by_cases h21 : a < 107755
        · exact moves20 _ (by omega) (by omega)
        · by_cases h22 : a < 107763
          · exact moves21 _ (by omega) (by omega)
          · exact moves22 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 1048 id < 116067)
    (h : address 1048 id < RankThreeLowData.upper 1048) :
    CheckedAddress (address 1048 id) := by
  have eq : address 1048 id = address 1048 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked1048Local : Checked (Archive.basis 3 1048) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1048.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1048 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1048
    (row1048.sound (by decide) tags1048 terminal1048 replay1048) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1048.hits (RankThreeLowData.stars 1048) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1048.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 1048 localChecks id ordered f high


#print axioms checked1048Local

end Levine.RankThreeLowCharts.Chart1048
