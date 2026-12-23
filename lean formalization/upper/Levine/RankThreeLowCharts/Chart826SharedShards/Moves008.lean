import Levine.RankThreeLowCharts.Chart826SharedShards.Input
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart826
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move98530 : moveTest 98530 = true := by kernel_check_true
private theorem target98530 : target (flat 98530) = 41929 := of_decide_eq_true (by kernel_check_true)

private theorem move98531 : moveTest 98531 = true := by kernel_check_true
private theorem target98531 : target (flat 98531) = 41944 := of_decide_eq_true (by kernel_check_true)

private theorem move98532 : moveTest 98532 = true := by kernel_check_true
private theorem target98532 : target (flat 98532) = 41936 := of_decide_eq_true (by kernel_check_true)

private theorem move98533 : moveTest 98533 = true := by kernel_check_true
private theorem target98533 : target (flat 98533) = 41942 := of_decide_eq_true (by kernel_check_true)

private theorem move98534 : moveTest 98534 = true := by kernel_check_true
private theorem target98534 : target (flat 98534) = 41945 := of_decide_eq_true (by kernel_check_true)

private theorem move98535 : moveTest 98535 = true := by kernel_check_true
private theorem target98535 : target (flat 98535) = 41943 := of_decide_eq_true (by kernel_check_true)

private theorem move98536 : moveTest 98536 = true := by kernel_check_true
private theorem target98536 : target (flat 98536) = 41937 := of_decide_eq_true (by kernel_check_true)

private theorem move98537 : moveTest 98537 = true := by kernel_check_true
private theorem target98537 : target (flat 98537) = 41946 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 98530 ≤ a) (hi : a < 98538) :
    CheckedAddress a := by
  have choice : a = 98530 ∨ a = 98531 ∨ a = 98532 ∨ a = 98533 ∨ a = 98534 ∨ a = 98535 ∨ a = 98536 ∨ a = 98537 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target98530]
    exact ⟨move98530, price41929⟩
  · unfold CheckedAddress
    rw [target98531]
    exact ⟨move98531, price41944⟩
  · unfold CheckedAddress
    rw [target98532]
    exact ⟨move98532, price41936⟩
  · unfold CheckedAddress
    rw [target98533]
    exact ⟨move98533, price41942⟩
  · unfold CheckedAddress
    rw [target98534]
    exact ⟨move98534, price41945⟩
  · unfold CheckedAddress
    rw [target98535]
    exact ⟨move98535, price41943⟩
  · unfold CheckedAddress
    rw [target98536]
    exact ⟨move98536, price41937⟩
  · unfold CheckedAddress
    rw [target98537]
    exact ⟨move98537, price41946⟩

end Levine.RankThreeLowCharts.Chart826
