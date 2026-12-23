import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68595 : moveTest 68595 = true := by kernel_check_true
private theorem target68595 : target (flat 68595) = 24095 := of_decide_eq_true (by kernel_check_true)

private theorem move68596 : moveTest 68596 = true := by kernel_check_true
private theorem target68596 : target (flat 68596) = 24095 := of_decide_eq_true (by kernel_check_true)

private theorem move68597 : moveTest 68597 = true := by kernel_check_true
private theorem target68597 : target (flat 68597) = 24086 := of_decide_eq_true (by kernel_check_true)

private theorem move68598 : moveTest 68598 = true := by kernel_check_true
private theorem target68598 : target (flat 68598) = 24089 := of_decide_eq_true (by kernel_check_true)

private theorem move68599 : moveTest 68599 = true := by kernel_check_true
private theorem target68599 : target (flat 68599) = 24087 := of_decide_eq_true (by kernel_check_true)

private theorem move68600 : moveTest 68600 = true := by kernel_check_true
private theorem target68600 : target (flat 68600) = 24087 := of_decide_eq_true (by kernel_check_true)

private theorem move68601 : moveTest 68601 = true := by kernel_check_true
private theorem target68601 : target (flat 68601) = 24084 := of_decide_eq_true (by kernel_check_true)

private theorem move68602 : moveTest 68602 = true := by kernel_check_true
private theorem target68602 : target (flat 68602) = 24095 := of_decide_eq_true (by kernel_check_true)

theorem moves75 (a : ℕ) (lo : 68595 ≤ a) (hi : a < 68603) :
    CheckedAddress a := by
  have choice : a = 68595 ∨ a = 68596 ∨ a = 68597 ∨ a = 68598 ∨ a = 68599 ∨ a = 68600 ∨ a = 68601 ∨ a = 68602 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68595]
    exact ⟨move68595, price24095⟩
  · unfold CheckedAddress
    rw [target68596]
    exact ⟨move68596, price24095⟩
  · unfold CheckedAddress
    rw [target68597]
    exact ⟨move68597, price24086⟩
  · unfold CheckedAddress
    rw [target68598]
    exact ⟨move68598, price24089⟩
  · unfold CheckedAddress
    rw [target68599]
    exact ⟨move68599, price24087⟩
  · unfold CheckedAddress
    rw [target68600]
    exact ⟨move68600, price24087⟩
  · unfold CheckedAddress
    rw [target68601]
    exact ⟨move68601, price24084⟩
  · unfold CheckedAddress
    rw [target68602]
    exact ⟨move68602, price24095⟩

end Levine.RankThreeLowCharts.Chart428
