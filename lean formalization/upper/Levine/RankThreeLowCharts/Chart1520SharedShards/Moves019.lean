import Levine.RankThreeLowCharts.Chart1520SharedShards.Input
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices003

namespace Levine.RankThreeLowCharts.Chart1520
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move116015 : moveTest 116015 = true := by kernel_check_true
private theorem target116015 : target (flat 116015) = 50486 := of_decide_eq_true (by kernel_check_true)

private theorem move116016 : moveTest 116016 = true := by kernel_check_true
private theorem target116016 : target (flat 116016) = 50488 := of_decide_eq_true (by kernel_check_true)

private theorem move116017 : moveTest 116017 = true := by kernel_check_true
private theorem target116017 : target (flat 116017) = 50488 := of_decide_eq_true (by kernel_check_true)

private theorem move116018 : moveTest 116018 = true := by kernel_check_true
private theorem target116018 : target (flat 116018) = 50486 := of_decide_eq_true (by kernel_check_true)

private theorem move116019 : moveTest 116019 = true := by kernel_check_true
private theorem target116019 : target (flat 116019) = 50488 := of_decide_eq_true (by kernel_check_true)

private theorem move116020 : moveTest 116020 = true := by kernel_check_true
private theorem target116020 : target (flat 116020) = 50488 := of_decide_eq_true (by kernel_check_true)

private theorem move116021 : moveTest 116021 = true := by kernel_check_true
private theorem target116021 : target (flat 116021) = 50486 := of_decide_eq_true (by kernel_check_true)

private theorem move116022 : moveTest 116022 = true := by kernel_check_true
private theorem target116022 : target (flat 116022) = 50488 := of_decide_eq_true (by kernel_check_true)


theorem moves19 (a : ℕ) (lo : 116015 ≤ a) (hi : a < 116023) :
    CheckedAddress a := by
  have choice : a = 116015 ∨ a = 116016 ∨ a = 116017 ∨ a = 116018 ∨ a = 116019 ∨ a = 116020 ∨ a = 116021 ∨ a = 116022 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target116015]
    exact ⟨move116015, price50486⟩
  · unfold CheckedAddress
    rw [target116016]
    exact ⟨move116016, price50488⟩
  · unfold CheckedAddress
    rw [target116017]
    exact ⟨move116017, price50488⟩
  · unfold CheckedAddress
    rw [target116018]
    exact ⟨move116018, price50486⟩
  · unfold CheckedAddress
    rw [target116019]
    exact ⟨move116019, price50488⟩
  · unfold CheckedAddress
    rw [target116020]
    exact ⟨move116020, price50488⟩
  · unfold CheckedAddress
    rw [target116021]
    exact ⟨move116021, price50486⟩
  · unfold CheckedAddress
    rw [target116022]
    exact ⟨move116022, price50488⟩

end Levine.RankThreeLowCharts.Chart1520
