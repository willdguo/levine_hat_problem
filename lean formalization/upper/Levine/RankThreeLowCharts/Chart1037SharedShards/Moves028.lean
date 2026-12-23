import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices001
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

private theorem move106831 : moveTest 106831 = true := by kernel_check_true
private theorem target106831 : target (flat 106831) = 45339 := of_decide_eq_true (by kernel_check_true)

private theorem move106832 : moveTest 106832 = true := by kernel_check_true
private theorem target106832 : target (flat 106832) = 45348 := of_decide_eq_true (by kernel_check_true)

private theorem move106833 : moveTest 106833 = true := by kernel_check_true
private theorem target106833 : target (flat 106833) = 45340 := of_decide_eq_true (by kernel_check_true)

private theorem move106834 : moveTest 106834 = true := by kernel_check_true
private theorem target106834 : target (flat 106834) = 45339 := of_decide_eq_true (by kernel_check_true)

private theorem move106835 : moveTest 106835 = true := by kernel_check_true
private theorem target106835 : target (flat 106835) = 45351 := of_decide_eq_true (by kernel_check_true)

private theorem move106836 : moveTest 106836 = true := by kernel_check_true
private theorem target106836 : target (flat 106836) = 45348 := of_decide_eq_true (by kernel_check_true)

private theorem move106837 : moveTest 106837 = true := by kernel_check_true
private theorem target106837 : target (flat 106837) = 45338 := of_decide_eq_true (by kernel_check_true)

private theorem move106838 : moveTest 106838 = true := by kernel_check_true
private theorem target106838 : target (flat 106838) = 45326 := of_decide_eq_true (by kernel_check_true)

theorem moves28 (a : ℕ) (lo : 106831 ≤ a) (hi : a < 106839) :
    CheckedAddress a := by
  have choice : a = 106831 ∨ a = 106832 ∨ a = 106833 ∨ a = 106834 ∨ a = 106835 ∨ a = 106836 ∨ a = 106837 ∨ a = 106838 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106831]
    exact ⟨move106831, price45339⟩
  · unfold CheckedAddress
    rw [target106832]
    exact ⟨move106832, price45348⟩
  · unfold CheckedAddress
    rw [target106833]
    exact ⟨move106833, price45340⟩
  · unfold CheckedAddress
    rw [target106834]
    exact ⟨move106834, price45339⟩
  · unfold CheckedAddress
    rw [target106835]
    exact ⟨move106835, price45351⟩
  · unfold CheckedAddress
    rw [target106836]
    exact ⟨move106836, price45348⟩
  · unfold CheckedAddress
    rw [target106837]
    exact ⟨move106837, price45338⟩
  · unfold CheckedAddress
    rw [target106838]
    exact ⟨move106838, price45326⟩

end Levine.RankThreeLowCharts.Chart1037
