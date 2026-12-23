import Levine.RankThreeLowCharts.Chart373SharedShards.Input
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart373
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move65523 : moveTest 65523 = true := by kernel_check_true
private theorem target65523 : target (flat 65523) = 22587 := of_decide_eq_true (by kernel_check_true)

private theorem move65524 : moveTest 65524 = true := by kernel_check_true
private theorem target65524 : target (flat 65524) = 22591 := of_decide_eq_true (by kernel_check_true)

private theorem move65525 : moveTest 65525 = true := by kernel_check_true
private theorem target65525 : target (flat 65525) = 22595 := of_decide_eq_true (by kernel_check_true)

private theorem move65526 : moveTest 65526 = true := by kernel_check_true
private theorem target65526 : target (flat 65526) = 22613 := of_decide_eq_true (by kernel_check_true)

private theorem move65527 : moveTest 65527 = true := by kernel_check_true
private theorem target65527 : target (flat 65527) = 22612 := of_decide_eq_true (by kernel_check_true)

private theorem move65528 : moveTest 65528 = true := by kernel_check_true
private theorem target65528 : target (flat 65528) = 22605 := of_decide_eq_true (by kernel_check_true)

private theorem move65529 : moveTest 65529 = true := by kernel_check_true
private theorem target65529 : target (flat 65529) = 22615 := of_decide_eq_true (by kernel_check_true)

private theorem move65530 : moveTest 65530 = true := by kernel_check_true
private theorem target65530 : target (flat 65530) = 22603 := of_decide_eq_true (by kernel_check_true)

private theorem move65531 : moveTest 65531 = true := by kernel_check_true
private theorem target65531 : target (flat 65531) = 22625 := of_decide_eq_true (by kernel_check_true)

private theorem move65532 : moveTest 65532 = true := by kernel_check_true
private theorem target65532 : target (flat 65532) = 22647 := of_decide_eq_true (by kernel_check_true)

private theorem move65533 : moveTest 65533 = true := by kernel_check_true
private theorem target65533 : target (flat 65533) = 22637 := of_decide_eq_true (by kernel_check_true)

private theorem move65534 : moveTest 65534 = true := by kernel_check_true
private theorem target65534 : target (flat 65534) = 22601 := of_decide_eq_true (by kernel_check_true)

private theorem move65535 : moveTest 65535 = true := by kernel_check_true
private theorem target65535 : target (flat 65535) = 22617 := of_decide_eq_true (by kernel_check_true)

private theorem move65536 : moveTest 65536 = true := by kernel_check_true
private theorem target65536 : target (flat 65536) = 22619 := of_decide_eq_true (by kernel_check_true)

private theorem move65537 : moveTest 65537 = true := by kernel_check_true
private theorem target65537 : target (flat 65537) = 22597 := of_decide_eq_true (by kernel_check_true)

private theorem move65538 : moveTest 65538 = true := by kernel_check_true
private theorem target65538 : target (flat 65538) = 22607 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 65523 ≤ a) (hi : a < 65539) :
    CheckedAddress a := by
  have choice : a = 65523 ∨ a = 65524 ∨ a = 65525 ∨ a = 65526 ∨ a = 65527 ∨ a = 65528 ∨ a = 65529 ∨ a = 65530 ∨ a = 65531 ∨ a = 65532 ∨ a = 65533 ∨ a = 65534 ∨ a = 65535 ∨ a = 65536 ∨ a = 65537 ∨ a = 65538 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target65523]
    exact ⟨move65523, price22587⟩
  · unfold CheckedAddress
    rw [target65524]
    exact ⟨move65524, price22591⟩
  · unfold CheckedAddress
    rw [target65525]
    exact ⟨move65525, price22595⟩
  · unfold CheckedAddress
    rw [target65526]
    exact ⟨move65526, price22613⟩
  · unfold CheckedAddress
    rw [target65527]
    exact ⟨move65527, price22612⟩
  · unfold CheckedAddress
    rw [target65528]
    exact ⟨move65528, price22605⟩
  · unfold CheckedAddress
    rw [target65529]
    exact ⟨move65529, price22615⟩
  · unfold CheckedAddress
    rw [target65530]
    exact ⟨move65530, price22603⟩
  · unfold CheckedAddress
    rw [target65531]
    exact ⟨move65531, price22625⟩
  · unfold CheckedAddress
    rw [target65532]
    exact ⟨move65532, price22647⟩
  · unfold CheckedAddress
    rw [target65533]
    exact ⟨move65533, price22637⟩
  · unfold CheckedAddress
    rw [target65534]
    exact ⟨move65534, price22601⟩
  · unfold CheckedAddress
    rw [target65535]
    exact ⟨move65535, price22617⟩
  · unfold CheckedAddress
    rw [target65536]
    exact ⟨move65536, price22619⟩
  · unfold CheckedAddress
    rw [target65537]
    exact ⟨move65537, price22597⟩
  · unfold CheckedAddress
    rw [target65538]
    exact ⟨move65538, price22607⟩

end Levine.RankThreeLowCharts.Chart373
