import Levine.RankThreeLowCharts.Chart1471SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart1471SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart1471SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart1471SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart1471SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart1471SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart1471SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart1471SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart1471SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart1471SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart1471SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart1471SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart1471SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart1471SharedShards.Moves013
import Levine.RankThreeLowCharts.Chart1471SharedShards.Moves014
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay1471

namespace Levine.RankThreeLowCharts.Chart1471
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 1471 0 = 114619 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1471 = 114739 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 114619 ≤ a) (hi : a < 114739) :
    CheckedAddress a := by
  by_cases h7 : a < 114675
  · by_cases h3 : a < 114643
    · by_cases h1 : a < 114627
      · exact moves0 _ (by omega) (by omega)
      · by_cases h2 : a < 114635
        · exact moves1 _ (by omega) (by omega)
        · exact moves2 _ (by omega) (by omega)
    · by_cases h5 : a < 114659
      · by_cases h4 : a < 114651
        · exact moves3 _ (by omega) (by omega)
        · exact moves4 _ (by omega) (by omega)
      · by_cases h6 : a < 114667
        · exact moves5 _ (by omega) (by omega)
        · exact moves6 _ (by omega) (by omega)
  · by_cases h11 : a < 114707
    · by_cases h9 : a < 114691
      · by_cases h8 : a < 114683
        · exact moves7 _ (by omega) (by omega)
        · exact moves8 _ (by omega) (by omega)
      · by_cases h10 : a < 114699
        · exact moves9 _ (by omega) (by omega)
        · exact moves10 _ (by omega) (by omega)
    · by_cases h13 : a < 114723
      · by_cases h12 : a < 114715
        · exact moves11 _ (by omega) (by omega)
        · exact moves12 _ (by omega) (by omega)
      · by_cases h14 : a < 114731
        · exact moves13 _ (by omega) (by omega)
        · exact moves14 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 1471 id < 116067)
    (h : address 1471 id < RankThreeLowData.upper 1471) :
    CheckedAddress (address 1471 id) := by
  have eq : address 1471 id = address 1471 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked1471Local : Checked (Archive.basis 3 1471) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1471.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1471 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1471
    (row1471.sound (by decide) tags1471 terminal1471 replay1471) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1471.hits (RankThreeLowData.stars 1471) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1471.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 1471 localChecks id ordered f high


#print axioms checked1471Local

end Levine.RankThreeLowCharts.Chart1471
