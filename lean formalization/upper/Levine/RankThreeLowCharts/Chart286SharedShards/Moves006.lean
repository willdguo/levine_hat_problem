import Levine.RankThreeLowCharts.Chart286SharedShards.Input
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart286
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57569 : moveTest 57569 = true := by kernel_check_true
private theorem target57569 : target (flat 57569) = 19043 := of_decide_eq_true (by kernel_check_true)

private theorem move57570 : moveTest 57570 = true := by kernel_check_true
private theorem target57570 : target (flat 57570) = 19068 := of_decide_eq_true (by kernel_check_true)

private theorem move57571 : moveTest 57571 = true := by kernel_check_true
private theorem target57571 : target (flat 57571) = 19070 := of_decide_eq_true (by kernel_check_true)

private theorem move57572 : moveTest 57572 = true := by kernel_check_true
private theorem target57572 : target (flat 57572) = 19070 := of_decide_eq_true (by kernel_check_true)

private theorem move57573 : moveTest 57573 = true := by kernel_check_true
private theorem target57573 : target (flat 57573) = 19044 := of_decide_eq_true (by kernel_check_true)

private theorem move57574 : moveTest 57574 = true := by kernel_check_true
private theorem target57574 : target (flat 57574) = 19044 := of_decide_eq_true (by kernel_check_true)

private theorem move57575 : moveTest 57575 = true := by kernel_check_true
private theorem target57575 : target (flat 57575) = 19036 := of_decide_eq_true (by kernel_check_true)

private theorem move57576 : moveTest 57576 = true := by kernel_check_true
private theorem target57576 : target (flat 57576) = 19031 := of_decide_eq_true (by kernel_check_true)

private theorem move57577 : moveTest 57577 = true := by kernel_check_true
private theorem target57577 : target (flat 57577) = 19055 := of_decide_eq_true (by kernel_check_true)

private theorem move57578 : moveTest 57578 = true := by kernel_check_true
private theorem target57578 : target (flat 57578) = 19036 := of_decide_eq_true (by kernel_check_true)

private theorem move57579 : moveTest 57579 = true := by kernel_check_true
private theorem target57579 : target (flat 57579) = 19031 := of_decide_eq_true (by kernel_check_true)

private theorem move57580 : moveTest 57580 = true := by kernel_check_true
private theorem target57580 : target (flat 57580) = 19055 := of_decide_eq_true (by kernel_check_true)

private theorem move57581 : moveTest 57581 = true := by kernel_check_true
private theorem target57581 : target (flat 57581) = 19063 := of_decide_eq_true (by kernel_check_true)

private theorem move57582 : moveTest 57582 = true := by kernel_check_true
private theorem target57582 : target (flat 57582) = 19063 := of_decide_eq_true (by kernel_check_true)

private theorem move57583 : moveTest 57583 = true := by kernel_check_true
private theorem target57583 : target (flat 57583) = 19075 := of_decide_eq_true (by kernel_check_true)

private theorem move57584 : moveTest 57584 = true := by kernel_check_true
private theorem target57584 : target (flat 57584) = 19075 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 57569 ≤ a) (hi : a < 57585) :
    CheckedAddress a := by
  have choice : a = 57569 ∨ a = 57570 ∨ a = 57571 ∨ a = 57572 ∨ a = 57573 ∨ a = 57574 ∨ a = 57575 ∨ a = 57576 ∨ a = 57577 ∨ a = 57578 ∨ a = 57579 ∨ a = 57580 ∨ a = 57581 ∨ a = 57582 ∨ a = 57583 ∨ a = 57584 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57569]
    exact ⟨move57569, price19043⟩
  · unfold CheckedAddress
    rw [target57570]
    exact ⟨move57570, price19068⟩
  · unfold CheckedAddress
    rw [target57571]
    exact ⟨move57571, price19070⟩
  · unfold CheckedAddress
    rw [target57572]
    exact ⟨move57572, price19070⟩
  · unfold CheckedAddress
    rw [target57573]
    exact ⟨move57573, price19044⟩
  · unfold CheckedAddress
    rw [target57574]
    exact ⟨move57574, price19044⟩
  · unfold CheckedAddress
    rw [target57575]
    exact ⟨move57575, price19036⟩
  · unfold CheckedAddress
    rw [target57576]
    exact ⟨move57576, price19031⟩
  · unfold CheckedAddress
    rw [target57577]
    exact ⟨move57577, price19055⟩
  · unfold CheckedAddress
    rw [target57578]
    exact ⟨move57578, price19036⟩
  · unfold CheckedAddress
    rw [target57579]
    exact ⟨move57579, price19031⟩
  · unfold CheckedAddress
    rw [target57580]
    exact ⟨move57580, price19055⟩
  · unfold CheckedAddress
    rw [target57581]
    exact ⟨move57581, price19063⟩
  · unfold CheckedAddress
    rw [target57582]
    exact ⟨move57582, price19063⟩
  · unfold CheckedAddress
    rw [target57583]
    exact ⟨move57583, price19075⟩
  · unfold CheckedAddress
    rw [target57584]
    exact ⟨move57584, price19075⟩

end Levine.RankThreeLowCharts.Chart286
