import Levine.RankThreeLowCharts.Chart1520SharedShards.Input
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices002

namespace Levine.RankThreeLowCharts.Chart1520
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115951 : moveTest 115951 = true := by kernel_check_true
private theorem target115951 : target (flat 115951) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move115952 : moveTest 115952 = true := by kernel_check_true
private theorem target115952 : target (flat 115952) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move115953 : moveTest 115953 = true := by kernel_check_true
private theorem target115953 : target (flat 115953) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move115954 : moveTest 115954 = true := by kernel_check_true
private theorem target115954 : target (flat 115954) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move115955 : moveTest 115955 = true := by kernel_check_true
private theorem target115955 : target (flat 115955) = 50483 := of_decide_eq_true (by kernel_check_true)

private theorem move115956 : moveTest 115956 = true := by kernel_check_true
private theorem target115956 : target (flat 115956) = 50483 := of_decide_eq_true (by kernel_check_true)

private theorem move115957 : moveTest 115957 = true := by kernel_check_true
private theorem target115957 : target (flat 115957) = 50483 := of_decide_eq_true (by kernel_check_true)

private theorem move115958 : moveTest 115958 = true := by kernel_check_true
private theorem target115958 : target (flat 115958) = 50483 := of_decide_eq_true (by kernel_check_true)


theorem moves11 (a : ℕ) (lo : 115951 ≤ a) (hi : a < 115959) :
    CheckedAddress a := by
  have choice : a = 115951 ∨ a = 115952 ∨ a = 115953 ∨ a = 115954 ∨ a = 115955 ∨ a = 115956 ∨ a = 115957 ∨ a = 115958 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115951]
    exact ⟨move115951, price50487⟩
  · unfold CheckedAddress
    rw [target115952]
    exact ⟨move115952, price50487⟩
  · unfold CheckedAddress
    rw [target115953]
    exact ⟨move115953, price50487⟩
  · unfold CheckedAddress
    rw [target115954]
    exact ⟨move115954, price50487⟩
  · unfold CheckedAddress
    rw [target115955]
    exact ⟨move115955, price50483⟩
  · unfold CheckedAddress
    rw [target115956]
    exact ⟨move115956, price50483⟩
  · unfold CheckedAddress
    rw [target115957]
    exact ⟨move115957, price50483⟩
  · unfold CheckedAddress
    rw [target115958]
    exact ⟨move115958, price50483⟩

end Levine.RankThreeLowCharts.Chart1520
