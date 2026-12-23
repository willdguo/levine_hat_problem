import Levine.RankThreeLowCharts.Chart842SharedShards.Input
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart842
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move98965 : moveTest 98965 = true := by kernel_check_true
private theorem target98965 : target (flat 98965) = 42219 := of_decide_eq_true (by kernel_check_true)

private theorem move98966 : moveTest 98966 = true := by kernel_check_true
private theorem target98966 : target (flat 98966) = 42242 := of_decide_eq_true (by kernel_check_true)

private theorem move98967 : moveTest 98967 = true := by kernel_check_true
private theorem target98967 : target (flat 98967) = 42227 := of_decide_eq_true (by kernel_check_true)

private theorem move98968 : moveTest 98968 = true := by kernel_check_true
private theorem target98968 : target (flat 98968) = 42218 := of_decide_eq_true (by kernel_check_true)

private theorem move98969 : moveTest 98969 = true := by kernel_check_true
private theorem target98969 : target (flat 98969) = 42213 := of_decide_eq_true (by kernel_check_true)

private theorem move98970 : moveTest 98970 = true := by kernel_check_true
private theorem target98970 : target (flat 98970) = 42233 := of_decide_eq_true (by kernel_check_true)

private theorem move98971 : moveTest 98971 = true := by kernel_check_true
private theorem target98971 : target (flat 98971) = 42239 := of_decide_eq_true (by kernel_check_true)

private theorem move98972 : moveTest 98972 = true := by kernel_check_true
private theorem target98972 : target (flat 98972) = 42225 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 98965 ≤ a) (hi : a < 98973) :
    CheckedAddress a := by
  have choice : a = 98965 ∨ a = 98966 ∨ a = 98967 ∨ a = 98968 ∨ a = 98969 ∨ a = 98970 ∨ a = 98971 ∨ a = 98972 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target98965]
    exact ⟨move98965, price42219⟩
  · unfold CheckedAddress
    rw [target98966]
    exact ⟨move98966, price42242⟩
  · unfold CheckedAddress
    rw [target98967]
    exact ⟨move98967, price42227⟩
  · unfold CheckedAddress
    rw [target98968]
    exact ⟨move98968, price42218⟩
  · unfold CheckedAddress
    rw [target98969]
    exact ⟨move98969, price42213⟩
  · unfold CheckedAddress
    rw [target98970]
    exact ⟨move98970, price42233⟩
  · unfold CheckedAddress
    rw [target98971]
    exact ⟨move98971, price42239⟩
  · unfold CheckedAddress
    rw [target98972]
    exact ⟨move98972, price42225⟩

end Levine.RankThreeLowCharts.Chart842
