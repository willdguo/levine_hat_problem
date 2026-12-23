import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68499 : moveTest 68499 = true := by kernel_check_true
private theorem target68499 : target (flat 68499) = 24084 := of_decide_eq_true (by kernel_check_true)

private theorem move68500 : moveTest 68500 = true := by kernel_check_true
private theorem target68500 : target (flat 68500) = 24107 := of_decide_eq_true (by kernel_check_true)

private theorem move68501 : moveTest 68501 = true := by kernel_check_true
private theorem target68501 : target (flat 68501) = 24107 := of_decide_eq_true (by kernel_check_true)

private theorem move68502 : moveTest 68502 = true := by kernel_check_true
private theorem target68502 : target (flat 68502) = 24108 := of_decide_eq_true (by kernel_check_true)

private theorem move68503 : moveTest 68503 = true := by kernel_check_true
private theorem target68503 : target (flat 68503) = 24108 := of_decide_eq_true (by kernel_check_true)

private theorem move68504 : moveTest 68504 = true := by kernel_check_true
private theorem target68504 : target (flat 68504) = 24106 := of_decide_eq_true (by kernel_check_true)

private theorem move68505 : moveTest 68505 = true := by kernel_check_true
private theorem target68505 : target (flat 68505) = 24106 := of_decide_eq_true (by kernel_check_true)

private theorem move68506 : moveTest 68506 = true := by kernel_check_true
private theorem target68506 : target (flat 68506) = 24092 := of_decide_eq_true (by kernel_check_true)

theorem moves63 (a : ℕ) (lo : 68499 ≤ a) (hi : a < 68507) :
    CheckedAddress a := by
  have choice : a = 68499 ∨ a = 68500 ∨ a = 68501 ∨ a = 68502 ∨ a = 68503 ∨ a = 68504 ∨ a = 68505 ∨ a = 68506 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68499]
    exact ⟨move68499, price24084⟩
  · unfold CheckedAddress
    rw [target68500]
    exact ⟨move68500, price24107⟩
  · unfold CheckedAddress
    rw [target68501]
    exact ⟨move68501, price24107⟩
  · unfold CheckedAddress
    rw [target68502]
    exact ⟨move68502, price24108⟩
  · unfold CheckedAddress
    rw [target68503]
    exact ⟨move68503, price24108⟩
  · unfold CheckedAddress
    rw [target68504]
    exact ⟨move68504, price24106⟩
  · unfold CheckedAddress
    rw [target68505]
    exact ⟨move68505, price24106⟩
  · unfold CheckedAddress
    rw [target68506]
    exact ⟨move68506, price24092⟩

end Levine.RankThreeLowCharts.Chart428
