import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106615 : moveTest 106615 = true := by kernel_check_true
private theorem target106615 : target (flat 106615) = 45355 := of_decide_eq_true (by kernel_check_true)

private theorem move106616 : moveTest 106616 = true := by kernel_check_true
private theorem target106616 : target (flat 106616) = 45355 := of_decide_eq_true (by kernel_check_true)

private theorem move106617 : moveTest 106617 = true := by kernel_check_true
private theorem target106617 : target (flat 106617) = 45355 := of_decide_eq_true (by kernel_check_true)

private theorem move106618 : moveTest 106618 = true := by kernel_check_true
private theorem target106618 : target (flat 106618) = 45353 := of_decide_eq_true (by kernel_check_true)

private theorem move106619 : moveTest 106619 = true := by kernel_check_true
private theorem target106619 : target (flat 106619) = 45355 := of_decide_eq_true (by kernel_check_true)

private theorem move106620 : moveTest 106620 = true := by kernel_check_true
private theorem target106620 : target (flat 106620) = 45355 := of_decide_eq_true (by kernel_check_true)

private theorem move106621 : moveTest 106621 = true := by kernel_check_true
private theorem target106621 : target (flat 106621) = 45352 := of_decide_eq_true (by kernel_check_true)

private theorem move106622 : moveTest 106622 = true := by kernel_check_true
private theorem target106622 : target (flat 106622) = 45352 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 106615 ≤ a) (hi : a < 106623) :
    CheckedAddress a := by
  have choice : a = 106615 ∨ a = 106616 ∨ a = 106617 ∨ a = 106618 ∨ a = 106619 ∨ a = 106620 ∨ a = 106621 ∨ a = 106622 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106615]
    exact ⟨move106615, price45355⟩
  · unfold CheckedAddress
    rw [target106616]
    exact ⟨move106616, price45355⟩
  · unfold CheckedAddress
    rw [target106617]
    exact ⟨move106617, price45355⟩
  · unfold CheckedAddress
    rw [target106618]
    exact ⟨move106618, price45353⟩
  · unfold CheckedAddress
    rw [target106619]
    exact ⟨move106619, price45355⟩
  · unfold CheckedAddress
    rw [target106620]
    exact ⟨move106620, price45355⟩
  · unfold CheckedAddress
    rw [target106621]
    exact ⟨move106621, price45352⟩
  · unfold CheckedAddress
    rw [target106622]
    exact ⟨move106622, price45352⟩

end Levine.RankThreeLowCharts.Chart1037
