import Levine.RankThreeLowCharts.Chart1092SharedShards.Input
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices022
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices023

namespace Levine.RankThreeLowCharts.Chart1092
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move109021 : moveTest 109021 = true := by kernel_check_true
private theorem target109021 : target (flat 109021) = 45810 := of_decide_eq_true (by kernel_check_true)

private theorem move109022 : moveTest 109022 = true := by kernel_check_true
private theorem target109022 : target (flat 109022) = 45833 := of_decide_eq_true (by kernel_check_true)

private theorem move109023 : moveTest 109023 = true := by kernel_check_true
private theorem target109023 : target (flat 109023) = 45834 := of_decide_eq_true (by kernel_check_true)

private theorem move109024 : moveTest 109024 = true := by kernel_check_true
private theorem target109024 : target (flat 109024) = 45813 := of_decide_eq_true (by kernel_check_true)

private theorem move109025 : moveTest 109025 = true := by kernel_check_true
private theorem target109025 : target (flat 109025) = 45814 := of_decide_eq_true (by kernel_check_true)

private theorem move109026 : moveTest 109026 = true := by kernel_check_true
private theorem target109026 : target (flat 109026) = 45835 := of_decide_eq_true (by kernel_check_true)

private theorem move109027 : moveTest 109027 = true := by kernel_check_true
private theorem target109027 : target (flat 109027) = 45789 := of_decide_eq_true (by kernel_check_true)

private theorem move109028 : moveTest 109028 = true := by kernel_check_true
private theorem target109028 : target (flat 109028) = 45790 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 109021 ≤ a) (hi : a < 109029) :
    CheckedAddress a := by
  have choice : a = 109021 ∨ a = 109022 ∨ a = 109023 ∨ a = 109024 ∨ a = 109025 ∨ a = 109026 ∨ a = 109027 ∨ a = 109028 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target109021]
    exact ⟨move109021, price45810⟩
  · unfold CheckedAddress
    rw [target109022]
    exact ⟨move109022, price45833⟩
  · unfold CheckedAddress
    rw [target109023]
    exact ⟨move109023, price45834⟩
  · unfold CheckedAddress
    rw [target109024]
    exact ⟨move109024, price45813⟩
  · unfold CheckedAddress
    rw [target109025]
    exact ⟨move109025, price45814⟩
  · unfold CheckedAddress
    rw [target109026]
    exact ⟨move109026, price45835⟩
  · unfold CheckedAddress
    rw [target109027]
    exact ⟨move109027, price45789⟩
  · unfold CheckedAddress
    rw [target109028]
    exact ⟨move109028, price45790⟩

end Levine.RankThreeLowCharts.Chart1092
