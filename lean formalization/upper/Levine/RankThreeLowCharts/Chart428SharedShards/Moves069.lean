import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices003

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68547 : moveTest 68547 = true := by kernel_check_true
private theorem target68547 : target (flat 68547) = 24079 := of_decide_eq_true (by kernel_check_true)

private theorem move68548 : moveTest 68548 = true := by kernel_check_true
private theorem target68548 : target (flat 68548) = 24078 := of_decide_eq_true (by kernel_check_true)

private theorem move68549 : moveTest 68549 = true := by kernel_check_true
private theorem target68549 : target (flat 68549) = 24082 := of_decide_eq_true (by kernel_check_true)

private theorem move68550 : moveTest 68550 = true := by kernel_check_true
private theorem target68550 : target (flat 68550) = 24082 := of_decide_eq_true (by kernel_check_true)

private theorem move68551 : moveTest 68551 = true := by kernel_check_true
private theorem target68551 : target (flat 68551) = 24078 := of_decide_eq_true (by kernel_check_true)

private theorem move68552 : moveTest 68552 = true := by kernel_check_true
private theorem target68552 : target (flat 68552) = 24085 := of_decide_eq_true (by kernel_check_true)

private theorem move68553 : moveTest 68553 = true := by kernel_check_true
private theorem target68553 : target (flat 68553) = 24085 := of_decide_eq_true (by kernel_check_true)

private theorem move68554 : moveTest 68554 = true := by kernel_check_true
private theorem target68554 : target (flat 68554) = 24083 := of_decide_eq_true (by kernel_check_true)

theorem moves69 (a : ℕ) (lo : 68547 ≤ a) (hi : a < 68555) :
    CheckedAddress a := by
  have choice : a = 68547 ∨ a = 68548 ∨ a = 68549 ∨ a = 68550 ∨ a = 68551 ∨ a = 68552 ∨ a = 68553 ∨ a = 68554 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68547]
    exact ⟨move68547, price24079⟩
  · unfold CheckedAddress
    rw [target68548]
    exact ⟨move68548, price24078⟩
  · unfold CheckedAddress
    rw [target68549]
    exact ⟨move68549, price24082⟩
  · unfold CheckedAddress
    rw [target68550]
    exact ⟨move68550, price24082⟩
  · unfold CheckedAddress
    rw [target68551]
    exact ⟨move68551, price24078⟩
  · unfold CheckedAddress
    rw [target68552]
    exact ⟨move68552, price24085⟩
  · unfold CheckedAddress
    rw [target68553]
    exact ⟨move68553, price24085⟩
  · unfold CheckedAddress
    rw [target68554]
    exact ⟨move68554, price24083⟩

end Levine.RankThreeLowCharts.Chart428
