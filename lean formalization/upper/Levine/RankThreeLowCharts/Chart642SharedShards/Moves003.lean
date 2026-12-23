import Levine.RankThreeLowCharts.Chart642SharedShards.Input
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices022
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices023
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices024

namespace Levine.RankThreeLowCharts.Chart642
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move88873 : moveTest 88873 = true := by kernel_check_true
private theorem target88873 : target (flat 88873) = 36253 := of_decide_eq_true (by kernel_check_true)

private theorem move88874 : moveTest 88874 = true := by kernel_check_true
private theorem target88874 : target (flat 88874) = 36254 := of_decide_eq_true (by kernel_check_true)

private theorem move88875 : moveTest 88875 = true := by kernel_check_true
private theorem target88875 : target (flat 88875) = 36253 := of_decide_eq_true (by kernel_check_true)

private theorem move88876 : moveTest 88876 = true := by kernel_check_true
private theorem target88876 : target (flat 88876) = 36257 := of_decide_eq_true (by kernel_check_true)

private theorem move88877 : moveTest 88877 = true := by kernel_check_true
private theorem target88877 : target (flat 88877) = 36258 := of_decide_eq_true (by kernel_check_true)

private theorem move88878 : moveTest 88878 = true := by kernel_check_true
private theorem target88878 : target (flat 88878) = 36275 := of_decide_eq_true (by kernel_check_true)

private theorem move88879 : moveTest 88879 = true := by kernel_check_true
private theorem target88879 : target (flat 88879) = 36279 := of_decide_eq_true (by kernel_check_true)

private theorem move88880 : moveTest 88880 = true := by kernel_check_true
private theorem target88880 : target (flat 88880) = 36276 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 88873 ≤ a) (hi : a < 88881) :
    CheckedAddress a := by
  have choice : a = 88873 ∨ a = 88874 ∨ a = 88875 ∨ a = 88876 ∨ a = 88877 ∨ a = 88878 ∨ a = 88879 ∨ a = 88880 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target88873]
    exact ⟨move88873, price36253⟩
  · unfold CheckedAddress
    rw [target88874]
    exact ⟨move88874, price36254⟩
  · unfold CheckedAddress
    rw [target88875]
    exact ⟨move88875, price36253⟩
  · unfold CheckedAddress
    rw [target88876]
    exact ⟨move88876, price36257⟩
  · unfold CheckedAddress
    rw [target88877]
    exact ⟨move88877, price36258⟩
  · unfold CheckedAddress
    rw [target88878]
    exact ⟨move88878, price36275⟩
  · unfold CheckedAddress
    rw [target88879]
    exact ⟨move88879, price36279⟩
  · unfold CheckedAddress
    rw [target88880]
    exact ⟨move88880, price36276⟩

end Levine.RankThreeLowCharts.Chart642
