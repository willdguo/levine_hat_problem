import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106655 : moveTest 106655 = true := by kernel_check_true
private theorem target106655 : target (flat 106655) = 45340 := of_decide_eq_true (by kernel_check_true)

private theorem move106656 : moveTest 106656 = true := by kernel_check_true
private theorem target106656 : target (flat 106656) = 45351 := of_decide_eq_true (by kernel_check_true)

private theorem move106657 : moveTest 106657 = true := by kernel_check_true
private theorem target106657 : target (flat 106657) = 45348 := of_decide_eq_true (by kernel_check_true)

private theorem move106658 : moveTest 106658 = true := by kernel_check_true
private theorem target106658 : target (flat 106658) = 45339 := of_decide_eq_true (by kernel_check_true)

private theorem move106659 : moveTest 106659 = true := by kernel_check_true
private theorem target106659 : target (flat 106659) = 45349 := of_decide_eq_true (by kernel_check_true)

private theorem move106660 : moveTest 106660 = true := by kernel_check_true
private theorem target106660 : target (flat 106660) = 45348 := of_decide_eq_true (by kernel_check_true)

private theorem move106661 : moveTest 106661 = true := by kernel_check_true
private theorem target106661 : target (flat 106661) = 45350 := of_decide_eq_true (by kernel_check_true)

private theorem move106662 : moveTest 106662 = true := by kernel_check_true
private theorem target106662 : target (flat 106662) = 45339 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 106655 ≤ a) (hi : a < 106663) :
    CheckedAddress a := by
  have choice : a = 106655 ∨ a = 106656 ∨ a = 106657 ∨ a = 106658 ∨ a = 106659 ∨ a = 106660 ∨ a = 106661 ∨ a = 106662 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106655]
    exact ⟨move106655, price45340⟩
  · unfold CheckedAddress
    rw [target106656]
    exact ⟨move106656, price45351⟩
  · unfold CheckedAddress
    rw [target106657]
    exact ⟨move106657, price45348⟩
  · unfold CheckedAddress
    rw [target106658]
    exact ⟨move106658, price45339⟩
  · unfold CheckedAddress
    rw [target106659]
    exact ⟨move106659, price45349⟩
  · unfold CheckedAddress
    rw [target106660]
    exact ⟨move106660, price45348⟩
  · unfold CheckedAddress
    rw [target106661]
    exact ⟨move106661, price45350⟩
  · unfold CheckedAddress
    rw [target106662]
    exact ⟨move106662, price45339⟩

end Levine.RankThreeLowCharts.Chart1037
