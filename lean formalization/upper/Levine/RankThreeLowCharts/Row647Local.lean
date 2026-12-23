import Levine.RankThreeLowCharts.Chart647SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart647SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart647SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart647SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart647SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart647SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart647SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart647SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart647SharedShards.Moves008
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0647

namespace Levine.RankThreeLowCharts.Chart647
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 647 0 = 88997 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 647 = 89128 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 88997 ≤ a) (hi : a < 89128) :
    CheckedAddress a := by
  by_cases h4 : a < 89061
  · by_cases h2 : a < 89029
    · by_cases h1 : a < 89013
      · exact moves0 _ (by omega) (by omega)
      · exact moves1 _ (by omega) (by omega)
    · by_cases h3 : a < 89045
      · exact moves2 _ (by omega) (by omega)
      · exact moves3 _ (by omega) (by omega)
  · by_cases h6 : a < 89093
    · by_cases h5 : a < 89077
      · exact moves4 _ (by omega) (by omega)
      · exact moves5 _ (by omega) (by omega)
    · by_cases h7 : a < 89109
      · exact moves6 _ (by omega) (by omega)
      · by_cases h8 : a < 89125
        · exact moves7 _ (by omega) (by omega)
        · exact moves8 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 647 id < 116067)
    (h : address 647 id < RankThreeLowData.upper 647) :
    CheckedAddress (address 647 id) := by
  have eq : address 647 id = address 647 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked647Local : Checked (Archive.basis 3 647) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row647.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 647 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal647
    (row647.sound (by decide) tags647 terminal647 replay647) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index647.hits (RankThreeLowData.stars 647) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index647.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 647 localChecks id ordered f high


#print axioms checked647Local

end Levine.RankThreeLowCharts.Chart647
