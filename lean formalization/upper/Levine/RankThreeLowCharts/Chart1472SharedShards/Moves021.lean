import Levine.RankThreeLowCharts.Chart1472SharedShards.Input
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart1472
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115075 : moveTest 115075 = true := by kernel_check_true
private theorem target115075 : target (flat 115075) = 50212 := of_decide_eq_true (by kernel_check_true)

private theorem move115076 : moveTest 115076 = true := by kernel_check_true
private theorem target115076 : target (flat 115076) = 50213 := of_decide_eq_true (by kernel_check_true)

private theorem move115077 : moveTest 115077 = true := by kernel_check_true
private theorem target115077 : target (flat 115077) = 50210 := of_decide_eq_true (by kernel_check_true)

private theorem move115078 : moveTest 115078 = true := by kernel_check_true
private theorem target115078 : target (flat 115078) = 50211 := of_decide_eq_true (by kernel_check_true)

private theorem move115079 : moveTest 115079 = true := by kernel_check_true
private theorem target115079 : target (flat 115079) = 50209 := of_decide_eq_true (by kernel_check_true)

private theorem move115080 : moveTest 115080 = true := by kernel_check_true
private theorem target115080 : target (flat 115080) = 50208 := of_decide_eq_true (by kernel_check_true)

private theorem move115081 : moveTest 115081 = true := by kernel_check_true
private theorem target115081 : target (flat 115081) = 50212 := of_decide_eq_true (by kernel_check_true)

private theorem move115082 : moveTest 115082 = true := by kernel_check_true
private theorem target115082 : target (flat 115082) = 50210 := of_decide_eq_true (by kernel_check_true)

private theorem move115083 : moveTest 115083 = true := by kernel_check_true
private theorem target115083 : target (flat 115083) = 50213 := of_decide_eq_true (by kernel_check_true)

private theorem move115084 : moveTest 115084 = true := by kernel_check_true
private theorem target115084 : target (flat 115084) = 50211 := of_decide_eq_true (by kernel_check_true)

private theorem move115085 : moveTest 115085 = true := by kernel_check_true
private theorem target115085 : target (flat 115085) = 50208 := of_decide_eq_true (by kernel_check_true)

private theorem move115086 : moveTest 115086 = true := by kernel_check_true
private theorem target115086 : target (flat 115086) = 50209 := of_decide_eq_true (by kernel_check_true)

theorem moves21 (a : ℕ) (lo : 115075 ≤ a) (hi : a < 115087) :
    CheckedAddress a := by
  have choice : a = 115075 ∨ a = 115076 ∨ a = 115077 ∨ a = 115078 ∨ a = 115079 ∨ a = 115080 ∨ a = 115081 ∨ a = 115082 ∨ a = 115083 ∨ a = 115084 ∨ a = 115085 ∨ a = 115086 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115075]
    exact ⟨move115075, price50212⟩
  · unfold CheckedAddress
    rw [target115076]
    exact ⟨move115076, price50213⟩
  · unfold CheckedAddress
    rw [target115077]
    exact ⟨move115077, price50210⟩
  · unfold CheckedAddress
    rw [target115078]
    exact ⟨move115078, price50211⟩
  · unfold CheckedAddress
    rw [target115079]
    exact ⟨move115079, price50209⟩
  · unfold CheckedAddress
    rw [target115080]
    exact ⟨move115080, price50208⟩
  · unfold CheckedAddress
    rw [target115081]
    exact ⟨move115081, price50212⟩
  · unfold CheckedAddress
    rw [target115082]
    exact ⟨move115082, price50210⟩
  · unfold CheckedAddress
    rw [target115083]
    exact ⟨move115083, price50213⟩
  · unfold CheckedAddress
    rw [target115084]
    exact ⟨move115084, price50211⟩
  · unfold CheckedAddress
    rw [target115085]
    exact ⟨move115085, price50208⟩
  · unfold CheckedAddress
    rw [target115086]
    exact ⟨move115086, price50209⟩

end Levine.RankThreeLowCharts.Chart1472
