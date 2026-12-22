import Levine.RankThreeLowCharts.Chart513SharedShards.Input
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices006

namespace Levine.RankThreeLowCharts.Chart513
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80536 : moveTest 80536 = true := by kernel_check_true
private theorem target80536 : target (flat 80536) = 30832 := of_decide_eq_true (by kernel_check_true)

private theorem move80537 : moveTest 80537 = true := by kernel_check_true
private theorem target80537 : target (flat 80537) = 30826 := of_decide_eq_true (by kernel_check_true)

private theorem move80538 : moveTest 80538 = true := by kernel_check_true
private theorem target80538 : target (flat 80538) = 30826 := of_decide_eq_true (by kernel_check_true)

private theorem move80539 : moveTest 80539 = true := by kernel_check_true
private theorem target80539 : target (flat 80539) = 30832 := of_decide_eq_true (by kernel_check_true)

private theorem move80540 : moveTest 80540 = true := by kernel_check_true
private theorem target80540 : target (flat 80540) = 30822 := of_decide_eq_true (by kernel_check_true)

private theorem move80541 : moveTest 80541 = true := by kernel_check_true
private theorem target80541 : target (flat 80541) = 30828 := of_decide_eq_true (by kernel_check_true)

private theorem move80542 : moveTest 80542 = true := by kernel_check_true
private theorem target80542 : target (flat 80542) = 30820 := of_decide_eq_true (by kernel_check_true)

private theorem move80543 : moveTest 80543 = true := by kernel_check_true
private theorem target80543 : target (flat 80543) = 30829 := of_decide_eq_true (by kernel_check_true)


theorem moves7 (a : ℕ) (lo : 80536 ≤ a) (hi : a < 80544) :
    CheckedAddress a := by
  have choice : a = 80536 ∨ a = 80537 ∨ a = 80538 ∨ a = 80539 ∨ a = 80540 ∨ a = 80541 ∨ a = 80542 ∨ a = 80543 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80536]
    exact ⟨move80536, price30832⟩
  · unfold CheckedAddress
    rw [target80537]
    exact ⟨move80537, price30826⟩
  · unfold CheckedAddress
    rw [target80538]
    exact ⟨move80538, price30826⟩
  · unfold CheckedAddress
    rw [target80539]
    exact ⟨move80539, price30832⟩
  · unfold CheckedAddress
    rw [target80540]
    exact ⟨move80540, price30822⟩
  · unfold CheckedAddress
    rw [target80541]
    exact ⟨move80541, price30828⟩
  · unfold CheckedAddress
    rw [target80542]
    exact ⟨move80542, price30820⟩
  · unfold CheckedAddress
    rw [target80543]
    exact ⟨move80543, price30829⟩

end Levine.RankThreeLowCharts.Chart513
