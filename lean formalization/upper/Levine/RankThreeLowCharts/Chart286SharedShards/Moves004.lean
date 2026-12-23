import Levine.RankThreeLowCharts.Chart286SharedShards.Input
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices006

namespace Levine.RankThreeLowCharts.Chart286
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57537 : moveTest 57537 = true := by kernel_check_true
private theorem target57537 : target (flat 57537) = 19063 := of_decide_eq_true (by kernel_check_true)

private theorem move57538 : moveTest 57538 = true := by kernel_check_true
private theorem target57538 : target (flat 57538) = 19044 := of_decide_eq_true (by kernel_check_true)

private theorem move57539 : moveTest 57539 = true := by kernel_check_true
private theorem target57539 : target (flat 57539) = 19031 := of_decide_eq_true (by kernel_check_true)

private theorem move57540 : moveTest 57540 = true := by kernel_check_true
private theorem target57540 : target (flat 57540) = 19063 := of_decide_eq_true (by kernel_check_true)

private theorem move57541 : moveTest 57541 = true := by kernel_check_true
private theorem target57541 : target (flat 57541) = 19055 := of_decide_eq_true (by kernel_check_true)

private theorem move57542 : moveTest 57542 = true := by kernel_check_true
private theorem target57542 : target (flat 57542) = 19055 := of_decide_eq_true (by kernel_check_true)

private theorem move57543 : moveTest 57543 = true := by kernel_check_true
private theorem target57543 : target (flat 57543) = 19043 := of_decide_eq_true (by kernel_check_true)

private theorem move57544 : moveTest 57544 = true := by kernel_check_true
private theorem target57544 : target (flat 57544) = 19043 := of_decide_eq_true (by kernel_check_true)

private theorem move57545 : moveTest 57545 = true := by kernel_check_true
private theorem target57545 : target (flat 57545) = 19035 := of_decide_eq_true (by kernel_check_true)

private theorem move57546 : moveTest 57546 = true := by kernel_check_true
private theorem target57546 : target (flat 57546) = 19033 := of_decide_eq_true (by kernel_check_true)

private theorem move57547 : moveTest 57547 = true := by kernel_check_true
private theorem target57547 : target (flat 57547) = 19070 := of_decide_eq_true (by kernel_check_true)

private theorem move57548 : moveTest 57548 = true := by kernel_check_true
private theorem target57548 : target (flat 57548) = 19035 := of_decide_eq_true (by kernel_check_true)

private theorem move57549 : moveTest 57549 = true := by kernel_check_true
private theorem target57549 : target (flat 57549) = 19033 := of_decide_eq_true (by kernel_check_true)

private theorem move57550 : moveTest 57550 = true := by kernel_check_true
private theorem target57550 : target (flat 57550) = 19070 := of_decide_eq_true (by kernel_check_true)

private theorem move57551 : moveTest 57551 = true := by kernel_check_true
private theorem target57551 : target (flat 57551) = 19068 := of_decide_eq_true (by kernel_check_true)

private theorem move57552 : moveTest 57552 = true := by kernel_check_true
private theorem target57552 : target (flat 57552) = 19068 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 57537 ≤ a) (hi : a < 57553) :
    CheckedAddress a := by
  have choice : a = 57537 ∨ a = 57538 ∨ a = 57539 ∨ a = 57540 ∨ a = 57541 ∨ a = 57542 ∨ a = 57543 ∨ a = 57544 ∨ a = 57545 ∨ a = 57546 ∨ a = 57547 ∨ a = 57548 ∨ a = 57549 ∨ a = 57550 ∨ a = 57551 ∨ a = 57552 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57537]
    exact ⟨move57537, price19063⟩
  · unfold CheckedAddress
    rw [target57538]
    exact ⟨move57538, price19044⟩
  · unfold CheckedAddress
    rw [target57539]
    exact ⟨move57539, price19031⟩
  · unfold CheckedAddress
    rw [target57540]
    exact ⟨move57540, price19063⟩
  · unfold CheckedAddress
    rw [target57541]
    exact ⟨move57541, price19055⟩
  · unfold CheckedAddress
    rw [target57542]
    exact ⟨move57542, price19055⟩
  · unfold CheckedAddress
    rw [target57543]
    exact ⟨move57543, price19043⟩
  · unfold CheckedAddress
    rw [target57544]
    exact ⟨move57544, price19043⟩
  · unfold CheckedAddress
    rw [target57545]
    exact ⟨move57545, price19035⟩
  · unfold CheckedAddress
    rw [target57546]
    exact ⟨move57546, price19033⟩
  · unfold CheckedAddress
    rw [target57547]
    exact ⟨move57547, price19070⟩
  · unfold CheckedAddress
    rw [target57548]
    exact ⟨move57548, price19035⟩
  · unfold CheckedAddress
    rw [target57549]
    exact ⟨move57549, price19033⟩
  · unfold CheckedAddress
    rw [target57550]
    exact ⟨move57550, price19070⟩
  · unfold CheckedAddress
    rw [target57551]
    exact ⟨move57551, price19068⟩
  · unfold CheckedAddress
    rw [target57552]
    exact ⟨move57552, price19068⟩

end Levine.RankThreeLowCharts.Chart286
