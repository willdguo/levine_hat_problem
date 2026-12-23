import Levine.RankThreeLowCharts.Chart634SharedShards.Input
import Levine.RankThreeLowCharts.Chart634SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart634SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart634SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart634SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart634SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart634SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart634SharedShards.Prices022

namespace Levine.RankThreeLowCharts.Chart634
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move88615 : moveTest 88615 = true := by kernel_check_true
private theorem target88615 : target (flat 88615) = 36098 := of_decide_eq_true (by kernel_check_true)

private theorem move88616 : moveTest 88616 = true := by kernel_check_true
private theorem target88616 : target (flat 88616) = 36100 := of_decide_eq_true (by kernel_check_true)

private theorem move88617 : moveTest 88617 = true := by kernel_check_true
private theorem target88617 : target (flat 88617) = 36083 := of_decide_eq_true (by kernel_check_true)

private theorem move88618 : moveTest 88618 = true := by kernel_check_true
private theorem target88618 : target (flat 88618) = 36079 := of_decide_eq_true (by kernel_check_true)

private theorem move88619 : moveTest 88619 = true := by kernel_check_true
private theorem target88619 : target (flat 88619) = 36115 := of_decide_eq_true (by kernel_check_true)

private theorem move88620 : moveTest 88620 = true := by kernel_check_true
private theorem target88620 : target (flat 88620) = 36099 := of_decide_eq_true (by kernel_check_true)

private theorem move88621 : moveTest 88621 = true := by kernel_check_true
private theorem target88621 : target (flat 88621) = 36111 := of_decide_eq_true (by kernel_check_true)

private theorem move88622 : moveTest 88622 = true := by kernel_check_true
private theorem target88622 : target (flat 88622) = 36104 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 88615 ≤ a) (hi : a < 88623) :
    CheckedAddress a := by
  have choice : a = 88615 ∨ a = 88616 ∨ a = 88617 ∨ a = 88618 ∨ a = 88619 ∨ a = 88620 ∨ a = 88621 ∨ a = 88622 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target88615]
    exact ⟨move88615, price36098⟩
  · unfold CheckedAddress
    rw [target88616]
    exact ⟨move88616, price36100⟩
  · unfold CheckedAddress
    rw [target88617]
    exact ⟨move88617, price36083⟩
  · unfold CheckedAddress
    rw [target88618]
    exact ⟨move88618, price36079⟩
  · unfold CheckedAddress
    rw [target88619]
    exact ⟨move88619, price36115⟩
  · unfold CheckedAddress
    rw [target88620]
    exact ⟨move88620, price36099⟩
  · unfold CheckedAddress
    rw [target88621]
    exact ⟨move88621, price36111⟩
  · unfold CheckedAddress
    rw [target88622]
    exact ⟨move88622, price36104⟩

end Levine.RankThreeLowCharts.Chart634
