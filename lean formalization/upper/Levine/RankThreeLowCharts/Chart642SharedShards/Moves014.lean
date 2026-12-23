import Levine.RankThreeLowCharts.Chart642SharedShards.Input
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices022
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices024

namespace Levine.RankThreeLowCharts.Chart642
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move88961 : moveTest 88961 = true := by kernel_check_true
private theorem target88961 : target (flat 88961) = 36256 := of_decide_eq_true (by kernel_check_true)

private theorem move88962 : moveTest 88962 = true := by kernel_check_true
private theorem target88962 : target (flat 88962) = 36270 := of_decide_eq_true (by kernel_check_true)

private theorem move88963 : moveTest 88963 = true := by kernel_check_true
private theorem target88963 : target (flat 88963) = 36274 := of_decide_eq_true (by kernel_check_true)

private theorem move88964 : moveTest 88964 = true := by kernel_check_true
private theorem target88964 : target (flat 88964) = 36278 := of_decide_eq_true (by kernel_check_true)

private theorem move88965 : moveTest 88965 = true := by kernel_check_true
private theorem target88965 : target (flat 88965) = 36256 := of_decide_eq_true (by kernel_check_true)

private theorem move88966 : moveTest 88966 = true := by kernel_check_true
private theorem target88966 : target (flat 88966) = 36270 := of_decide_eq_true (by kernel_check_true)

private theorem move88967 : moveTest 88967 = true := by kernel_check_true
private theorem target88967 : target (flat 88967) = 36278 := of_decide_eq_true (by kernel_check_true)

private theorem move88968 : moveTest 88968 = true := by kernel_check_true
private theorem target88968 : target (flat 88968) = 36274 := of_decide_eq_true (by kernel_check_true)

theorem moves14 (a : ℕ) (lo : 88961 ≤ a) (hi : a < 88969) :
    CheckedAddress a := by
  have choice : a = 88961 ∨ a = 88962 ∨ a = 88963 ∨ a = 88964 ∨ a = 88965 ∨ a = 88966 ∨ a = 88967 ∨ a = 88968 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target88961]
    exact ⟨move88961, price36256⟩
  · unfold CheckedAddress
    rw [target88962]
    exact ⟨move88962, price36270⟩
  · unfold CheckedAddress
    rw [target88963]
    exact ⟨move88963, price36274⟩
  · unfold CheckedAddress
    rw [target88964]
    exact ⟨move88964, price36278⟩
  · unfold CheckedAddress
    rw [target88965]
    exact ⟨move88965, price36256⟩
  · unfold CheckedAddress
    rw [target88966]
    exact ⟨move88966, price36270⟩
  · unfold CheckedAddress
    rw [target88967]
    exact ⟨move88967, price36278⟩
  · unfold CheckedAddress
    rw [target88968]
    exact ⟨move88968, price36274⟩

end Levine.RankThreeLowCharts.Chart642
