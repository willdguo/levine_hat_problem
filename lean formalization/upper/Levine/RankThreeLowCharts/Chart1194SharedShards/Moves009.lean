import Levine.RankThreeLowCharts.Chart1194SharedShards.Input
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices021

namespace Levine.RankThreeLowCharts.Chart1194
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move110532 : moveTest 110532 = true := by kernel_check_true
private theorem target110532 : target (flat 110532) = 46754 := of_decide_eq_true (by kernel_check_true)

private theorem move110533 : moveTest 110533 = true := by kernel_check_true
private theorem target110533 : target (flat 110533) = 46730 := of_decide_eq_true (by kernel_check_true)

private theorem move110534 : moveTest 110534 = true := by kernel_check_true
private theorem target110534 : target (flat 110534) = 46765 := of_decide_eq_true (by kernel_check_true)

private theorem move110535 : moveTest 110535 = true := by kernel_check_true
private theorem target110535 : target (flat 110535) = 46741 := of_decide_eq_true (by kernel_check_true)

private theorem move110536 : moveTest 110536 = true := by kernel_check_true
private theorem target110536 : target (flat 110536) = 46764 := of_decide_eq_true (by kernel_check_true)

private theorem move110537 : moveTest 110537 = true := by kernel_check_true
private theorem target110537 : target (flat 110537) = 46740 := of_decide_eq_true (by kernel_check_true)

private theorem move110538 : moveTest 110538 = true := by kernel_check_true
private theorem target110538 : target (flat 110538) = 46730 := of_decide_eq_true (by kernel_check_true)

private theorem move110539 : moveTest 110539 = true := by kernel_check_true
private theorem target110539 : target (flat 110539) = 46761 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 110532 ≤ a) (hi : a < 110540) :
    CheckedAddress a := by
  have choice : a = 110532 ∨ a = 110533 ∨ a = 110534 ∨ a = 110535 ∨ a = 110536 ∨ a = 110537 ∨ a = 110538 ∨ a = 110539 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target110532]
    exact ⟨move110532, price46754⟩
  · unfold CheckedAddress
    rw [target110533]
    exact ⟨move110533, price46730⟩
  · unfold CheckedAddress
    rw [target110534]
    exact ⟨move110534, price46765⟩
  · unfold CheckedAddress
    rw [target110535]
    exact ⟨move110535, price46741⟩
  · unfold CheckedAddress
    rw [target110536]
    exact ⟨move110536, price46764⟩
  · unfold CheckedAddress
    rw [target110537]
    exact ⟨move110537, price46740⟩
  · unfold CheckedAddress
    rw [target110538]
    exact ⟨move110538, price46730⟩
  · unfold CheckedAddress
    rw [target110539]
    exact ⟨move110539, price46761⟩

end Levine.RankThreeLowCharts.Chart1194
