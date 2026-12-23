import Levine.RankThreeLowCharts.Chart406SharedShards.Input
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart406
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move67374 : moveTest 67374 = true := by kernel_check_true
private theorem target67374 : target (flat 67374) = 23820 := of_decide_eq_true (by kernel_check_true)

private theorem move67375 : moveTest 67375 = true := by kernel_check_true
private theorem target67375 : target (flat 67375) = 23857 := of_decide_eq_true (by kernel_check_true)

private theorem move67376 : moveTest 67376 = true := by kernel_check_true
private theorem target67376 : target (flat 67376) = 23857 := of_decide_eq_true (by kernel_check_true)

private theorem move67377 : moveTest 67377 = true := by kernel_check_true
private theorem target67377 : target (flat 67377) = 23863 := of_decide_eq_true (by kernel_check_true)

private theorem move67378 : moveTest 67378 = true := by kernel_check_true
private theorem target67378 : target (flat 67378) = 23874 := of_decide_eq_true (by kernel_check_true)

private theorem move67379 : moveTest 67379 = true := by kernel_check_true
private theorem target67379 : target (flat 67379) = 23874 := of_decide_eq_true (by kernel_check_true)

private theorem move67380 : moveTest 67380 = true := by kernel_check_true
private theorem target67380 : target (flat 67380) = 23833 := of_decide_eq_true (by kernel_check_true)

private theorem move67381 : moveTest 67381 = true := by kernel_check_true
private theorem target67381 : target (flat 67381) = 23891 := of_decide_eq_true (by kernel_check_true)

private theorem move67382 : moveTest 67382 = true := by kernel_check_true
private theorem target67382 : target (flat 67382) = 23891 := of_decide_eq_true (by kernel_check_true)

private theorem move67383 : moveTest 67383 = true := by kernel_check_true
private theorem target67383 : target (flat 67383) = 23895 := of_decide_eq_true (by kernel_check_true)

private theorem move67384 : moveTest 67384 = true := by kernel_check_true
private theorem target67384 : target (flat 67384) = 23839 := of_decide_eq_true (by kernel_check_true)

private theorem move67385 : moveTest 67385 = true := by kernel_check_true
private theorem target67385 : target (flat 67385) = 23845 := of_decide_eq_true (by kernel_check_true)

private theorem move67386 : moveTest 67386 = true := by kernel_check_true
private theorem target67386 : target (flat 67386) = 23879 := of_decide_eq_true (by kernel_check_true)

private theorem move67387 : moveTest 67387 = true := by kernel_check_true
private theorem target67387 : target (flat 67387) = 23871 := of_decide_eq_true (by kernel_check_true)

private theorem move67388 : moveTest 67388 = true := by kernel_check_true
private theorem target67388 : target (flat 67388) = 23871 := of_decide_eq_true (by kernel_check_true)

private theorem move67389 : moveTest 67389 = true := by kernel_check_true
private theorem target67389 : target (flat 67389) = 23888 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 67374 ≤ a) (hi : a < 67390) :
    CheckedAddress a := by
  have choice : a = 67374 ∨ a = 67375 ∨ a = 67376 ∨ a = 67377 ∨ a = 67378 ∨ a = 67379 ∨ a = 67380 ∨ a = 67381 ∨ a = 67382 ∨ a = 67383 ∨ a = 67384 ∨ a = 67385 ∨ a = 67386 ∨ a = 67387 ∨ a = 67388 ∨ a = 67389 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target67374]
    exact ⟨move67374, price23820⟩
  · unfold CheckedAddress
    rw [target67375]
    exact ⟨move67375, price23857⟩
  · unfold CheckedAddress
    rw [target67376]
    exact ⟨move67376, price23857⟩
  · unfold CheckedAddress
    rw [target67377]
    exact ⟨move67377, price23863⟩
  · unfold CheckedAddress
    rw [target67378]
    exact ⟨move67378, price23874⟩
  · unfold CheckedAddress
    rw [target67379]
    exact ⟨move67379, price23874⟩
  · unfold CheckedAddress
    rw [target67380]
    exact ⟨move67380, price23833⟩
  · unfold CheckedAddress
    rw [target67381]
    exact ⟨move67381, price23891⟩
  · unfold CheckedAddress
    rw [target67382]
    exact ⟨move67382, price23891⟩
  · unfold CheckedAddress
    rw [target67383]
    exact ⟨move67383, price23895⟩
  · unfold CheckedAddress
    rw [target67384]
    exact ⟨move67384, price23839⟩
  · unfold CheckedAddress
    rw [target67385]
    exact ⟨move67385, price23845⟩
  · unfold CheckedAddress
    rw [target67386]
    exact ⟨move67386, price23879⟩
  · unfold CheckedAddress
    rw [target67387]
    exact ⟨move67387, price23871⟩
  · unfold CheckedAddress
    rw [target67388]
    exact ⟨move67388, price23871⟩
  · unfold CheckedAddress
    rw [target67389]
    exact ⟨move67389, price23888⟩

end Levine.RankThreeLowCharts.Chart406
