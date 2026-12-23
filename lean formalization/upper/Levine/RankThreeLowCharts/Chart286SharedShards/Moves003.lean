import Levine.RankThreeLowCharts.Chart286SharedShards.Input
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart286
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57521 : moveTest 57521 = true := by kernel_check_true
private theorem target57521 : target (flat 57521) = 19031 := of_decide_eq_true (by kernel_check_true)

private theorem move57522 : moveTest 57522 = true := by kernel_check_true
private theorem target57522 : target (flat 57522) = 19055 := of_decide_eq_true (by kernel_check_true)

private theorem move57523 : moveTest 57523 = true := by kernel_check_true
private theorem target57523 : target (flat 57523) = 19063 := of_decide_eq_true (by kernel_check_true)

private theorem move57524 : moveTest 57524 = true := by kernel_check_true
private theorem target57524 : target (flat 57524) = 19063 := of_decide_eq_true (by kernel_check_true)

private theorem move57525 : moveTest 57525 = true := by kernel_check_true
private theorem target57525 : target (flat 57525) = 19075 := of_decide_eq_true (by kernel_check_true)

private theorem move57526 : moveTest 57526 = true := by kernel_check_true
private theorem target57526 : target (flat 57526) = 19075 := of_decide_eq_true (by kernel_check_true)

private theorem move57527 : moveTest 57527 = true := by kernel_check_true
private theorem target57527 : target (flat 57527) = 19073 := of_decide_eq_true (by kernel_check_true)

private theorem move57528 : moveTest 57528 = true := by kernel_check_true
private theorem target57528 : target (flat 57528) = 19073 := of_decide_eq_true (by kernel_check_true)

private theorem move57529 : moveTest 57529 = true := by kernel_check_true
private theorem target57529 : target (flat 57529) = 19077 := of_decide_eq_true (by kernel_check_true)

private theorem move57530 : moveTest 57530 = true := by kernel_check_true
private theorem target57530 : target (flat 57530) = 19077 := of_decide_eq_true (by kernel_check_true)

private theorem move57531 : moveTest 57531 = true := by kernel_check_true
private theorem target57531 : target (flat 57531) = 19079 := of_decide_eq_true (by kernel_check_true)

private theorem move57532 : moveTest 57532 = true := by kernel_check_true
private theorem target57532 : target (flat 57532) = 19079 := of_decide_eq_true (by kernel_check_true)

private theorem move57533 : moveTest 57533 = true := by kernel_check_true
private theorem target57533 : target (flat 57533) = 19036 := of_decide_eq_true (by kernel_check_true)

private theorem move57534 : moveTest 57534 = true := by kernel_check_true
private theorem target57534 : target (flat 57534) = 19036 := of_decide_eq_true (by kernel_check_true)

private theorem move57535 : moveTest 57535 = true := by kernel_check_true
private theorem target57535 : target (flat 57535) = 19044 := of_decide_eq_true (by kernel_check_true)

private theorem move57536 : moveTest 57536 = true := by kernel_check_true
private theorem target57536 : target (flat 57536) = 19031 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 57521 ≤ a) (hi : a < 57537) :
    CheckedAddress a := by
  have choice : a = 57521 ∨ a = 57522 ∨ a = 57523 ∨ a = 57524 ∨ a = 57525 ∨ a = 57526 ∨ a = 57527 ∨ a = 57528 ∨ a = 57529 ∨ a = 57530 ∨ a = 57531 ∨ a = 57532 ∨ a = 57533 ∨ a = 57534 ∨ a = 57535 ∨ a = 57536 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57521]
    exact ⟨move57521, price19031⟩
  · unfold CheckedAddress
    rw [target57522]
    exact ⟨move57522, price19055⟩
  · unfold CheckedAddress
    rw [target57523]
    exact ⟨move57523, price19063⟩
  · unfold CheckedAddress
    rw [target57524]
    exact ⟨move57524, price19063⟩
  · unfold CheckedAddress
    rw [target57525]
    exact ⟨move57525, price19075⟩
  · unfold CheckedAddress
    rw [target57526]
    exact ⟨move57526, price19075⟩
  · unfold CheckedAddress
    rw [target57527]
    exact ⟨move57527, price19073⟩
  · unfold CheckedAddress
    rw [target57528]
    exact ⟨move57528, price19073⟩
  · unfold CheckedAddress
    rw [target57529]
    exact ⟨move57529, price19077⟩
  · unfold CheckedAddress
    rw [target57530]
    exact ⟨move57530, price19077⟩
  · unfold CheckedAddress
    rw [target57531]
    exact ⟨move57531, price19079⟩
  · unfold CheckedAddress
    rw [target57532]
    exact ⟨move57532, price19079⟩
  · unfold CheckedAddress
    rw [target57533]
    exact ⟨move57533, price19036⟩
  · unfold CheckedAddress
    rw [target57534]
    exact ⟨move57534, price19036⟩
  · unfold CheckedAddress
    rw [target57535]
    exact ⟨move57535, price19044⟩
  · unfold CheckedAddress
    rw [target57536]
    exact ⟨move57536, price19031⟩

end Levine.RankThreeLowCharts.Chart286
