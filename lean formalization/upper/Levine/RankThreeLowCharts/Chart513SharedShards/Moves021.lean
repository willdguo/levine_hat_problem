import Levine.RankThreeLowCharts.Chart513SharedShards.Input
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart513
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80648 : moveTest 80648 = true := by kernel_check_true
private theorem target80648 : target (flat 80648) = 30830 := of_decide_eq_true (by kernel_check_true)

private theorem move80649 : moveTest 80649 = true := by kernel_check_true
private theorem target80649 : target (flat 80649) = 30819 := of_decide_eq_true (by kernel_check_true)

private theorem move80650 : moveTest 80650 = true := by kernel_check_true
private theorem target80650 : target (flat 80650) = 30823 := of_decide_eq_true (by kernel_check_true)

private theorem move80651 : moveTest 80651 = true := by kernel_check_true
private theorem target80651 : target (flat 80651) = 30825 := of_decide_eq_true (by kernel_check_true)

private theorem move80652 : moveTest 80652 = true := by kernel_check_true
private theorem target80652 : target (flat 80652) = 30833 := of_decide_eq_true (by kernel_check_true)

private theorem move80653 : moveTest 80653 = true := by kernel_check_true
private theorem target80653 : target (flat 80653) = 30819 := of_decide_eq_true (by kernel_check_true)

private theorem move80654 : moveTest 80654 = true := by kernel_check_true
private theorem target80654 : target (flat 80654) = 30820 := of_decide_eq_true (by kernel_check_true)

private theorem move80655 : moveTest 80655 = true := by kernel_check_true
private theorem target80655 : target (flat 80655) = 30825 := of_decide_eq_true (by kernel_check_true)


theorem moves21 (a : ℕ) (lo : 80648 ≤ a) (hi : a < 80656) :
    CheckedAddress a := by
  have choice : a = 80648 ∨ a = 80649 ∨ a = 80650 ∨ a = 80651 ∨ a = 80652 ∨ a = 80653 ∨ a = 80654 ∨ a = 80655 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80648]
    exact ⟨move80648, price30830⟩
  · unfold CheckedAddress
    rw [target80649]
    exact ⟨move80649, price30819⟩
  · unfold CheckedAddress
    rw [target80650]
    exact ⟨move80650, price30823⟩
  · unfold CheckedAddress
    rw [target80651]
    exact ⟨move80651, price30825⟩
  · unfold CheckedAddress
    rw [target80652]
    exact ⟨move80652, price30833⟩
  · unfold CheckedAddress
    rw [target80653]
    exact ⟨move80653, price30819⟩
  · unfold CheckedAddress
    rw [target80654]
    exact ⟨move80654, price30820⟩
  · unfold CheckedAddress
    rw [target80655]
    exact ⟨move80655, price30825⟩

end Levine.RankThreeLowCharts.Chart513
