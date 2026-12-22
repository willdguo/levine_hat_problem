import Levine.RankThreeLowCharts.Chart1034SharedShards.Input
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart1034
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move105543 : moveTest 105543 = true := by kernel_check_true
private theorem target105543 : target (flat 105543) = 45275 := of_decide_eq_true (by kernel_check_true)

private theorem move105544 : moveTest 105544 = true := by kernel_check_true
private theorem target105544 : target (flat 105544) = 45275 := of_decide_eq_true (by kernel_check_true)

private theorem move105545 : moveTest 105545 = true := by kernel_check_true
private theorem target105545 : target (flat 105545) = 45263 := of_decide_eq_true (by kernel_check_true)

private theorem move105546 : moveTest 105546 = true := by kernel_check_true
private theorem target105546 : target (flat 105546) = 45263 := of_decide_eq_true (by kernel_check_true)

private theorem move105547 : moveTest 105547 = true := by kernel_check_true
private theorem target105547 : target (flat 105547) = 45263 := of_decide_eq_true (by kernel_check_true)

private theorem move105548 : moveTest 105548 = true := by kernel_check_true
private theorem target105548 : target (flat 105548) = 45263 := of_decide_eq_true (by kernel_check_true)

private theorem move105549 : moveTest 105549 = true := by kernel_check_true
private theorem target105549 : target (flat 105549) = 45275 := of_decide_eq_true (by kernel_check_true)

private theorem move105550 : moveTest 105550 = true := by kernel_check_true
private theorem target105550 : target (flat 105550) = 45275 := of_decide_eq_true (by kernel_check_true)


theorem moves12 (a : ℕ) (lo : 105543 ≤ a) (hi : a < 105551) :
    CheckedAddress a := by
  have choice : a = 105543 ∨ a = 105544 ∨ a = 105545 ∨ a = 105546 ∨ a = 105547 ∨ a = 105548 ∨ a = 105549 ∨ a = 105550 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target105543]
    exact ⟨move105543, price45275⟩
  · unfold CheckedAddress
    rw [target105544]
    exact ⟨move105544, price45275⟩
  · unfold CheckedAddress
    rw [target105545]
    exact ⟨move105545, price45263⟩
  · unfold CheckedAddress
    rw [target105546]
    exact ⟨move105546, price45263⟩
  · unfold CheckedAddress
    rw [target105547]
    exact ⟨move105547, price45263⟩
  · unfold CheckedAddress
    rw [target105548]
    exact ⟨move105548, price45263⟩
  · unfold CheckedAddress
    rw [target105549]
    exact ⟨move105549, price45275⟩
  · unfold CheckedAddress
    rw [target105550]
    exact ⟨move105550, price45275⟩

end Levine.RankThreeLowCharts.Chart1034
