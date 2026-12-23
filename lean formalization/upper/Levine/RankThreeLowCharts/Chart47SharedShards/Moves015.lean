import Levine.RankThreeLowCharts.Chart47SharedShards.Input
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart47
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move20256 : moveTest 20256 = true := by kernel_check_true
private theorem target20256 : target (flat 20256) = 3907 := of_decide_eq_true (by kernel_check_true)

private theorem move20257 : moveTest 20257 = true := by kernel_check_true
private theorem target20257 : target (flat 20257) = 3860 := of_decide_eq_true (by kernel_check_true)

private theorem move20258 : moveTest 20258 = true := by kernel_check_true
private theorem target20258 : target (flat 20258) = 3901 := of_decide_eq_true (by kernel_check_true)

private theorem move20259 : moveTest 20259 = true := by kernel_check_true
private theorem target20259 : target (flat 20259) = 3849 := of_decide_eq_true (by kernel_check_true)

private theorem move20260 : moveTest 20260 = true := by kernel_check_true
private theorem target20260 : target (flat 20260) = 3891 := of_decide_eq_true (by kernel_check_true)

private theorem move20261 : moveTest 20261 = true := by kernel_check_true
private theorem target20261 : target (flat 20261) = 3875 := of_decide_eq_true (by kernel_check_true)

private theorem move20262 : moveTest 20262 = true := by kernel_check_true
private theorem target20262 : target (flat 20262) = 3912 := of_decide_eq_true (by kernel_check_true)

private theorem move20263 : moveTest 20263 = true := by kernel_check_true
private theorem target20263 : target (flat 20263) = 3863 := of_decide_eq_true (by kernel_check_true)

private theorem move20264 : moveTest 20264 = true := by kernel_check_true
private theorem target20264 : target (flat 20264) = 3902 := of_decide_eq_true (by kernel_check_true)

private theorem move20265 : moveTest 20265 = true := by kernel_check_true
private theorem target20265 : target (flat 20265) = 3881 := of_decide_eq_true (by kernel_check_true)

private theorem move20266 : moveTest 20266 = true := by kernel_check_true
private theorem target20266 : target (flat 20266) = 3874 := of_decide_eq_true (by kernel_check_true)

private theorem move20267 : moveTest 20267 = true := by kernel_check_true
private theorem target20267 : target (flat 20267) = 3911 := of_decide_eq_true (by kernel_check_true)

private theorem move20268 : moveTest 20268 = true := by kernel_check_true
private theorem target20268 : target (flat 20268) = 3853 := of_decide_eq_true (by kernel_check_true)

private theorem move20269 : moveTest 20269 = true := by kernel_check_true
private theorem target20269 : target (flat 20269) = 3895 := of_decide_eq_true (by kernel_check_true)

private theorem move20270 : moveTest 20270 = true := by kernel_check_true
private theorem target20270 : target (flat 20270) = 3871 := of_decide_eq_true (by kernel_check_true)

private theorem move20271 : moveTest 20271 = true := by kernel_check_true
private theorem target20271 : target (flat 20271) = 3908 := of_decide_eq_true (by kernel_check_true)

theorem moves15 (a : ℕ) (lo : 20256 ≤ a) (hi : a < 20272) :
    CheckedAddress a := by
  have choice : a = 20256 ∨ a = 20257 ∨ a = 20258 ∨ a = 20259 ∨ a = 20260 ∨ a = 20261 ∨ a = 20262 ∨ a = 20263 ∨ a = 20264 ∨ a = 20265 ∨ a = 20266 ∨ a = 20267 ∨ a = 20268 ∨ a = 20269 ∨ a = 20270 ∨ a = 20271 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target20256]
    exact ⟨move20256, price3907⟩
  · unfold CheckedAddress
    rw [target20257]
    exact ⟨move20257, price3860⟩
  · unfold CheckedAddress
    rw [target20258]
    exact ⟨move20258, price3901⟩
  · unfold CheckedAddress
    rw [target20259]
    exact ⟨move20259, price3849⟩
  · unfold CheckedAddress
    rw [target20260]
    exact ⟨move20260, price3891⟩
  · unfold CheckedAddress
    rw [target20261]
    exact ⟨move20261, price3875⟩
  · unfold CheckedAddress
    rw [target20262]
    exact ⟨move20262, price3912⟩
  · unfold CheckedAddress
    rw [target20263]
    exact ⟨move20263, price3863⟩
  · unfold CheckedAddress
    rw [target20264]
    exact ⟨move20264, price3902⟩
  · unfold CheckedAddress
    rw [target20265]
    exact ⟨move20265, price3881⟩
  · unfold CheckedAddress
    rw [target20266]
    exact ⟨move20266, price3874⟩
  · unfold CheckedAddress
    rw [target20267]
    exact ⟨move20267, price3911⟩
  · unfold CheckedAddress
    rw [target20268]
    exact ⟨move20268, price3853⟩
  · unfold CheckedAddress
    rw [target20269]
    exact ⟨move20269, price3895⟩
  · unfold CheckedAddress
    rw [target20270]
    exact ⟨move20270, price3871⟩
  · unfold CheckedAddress
    rw [target20271]
    exact ⟨move20271, price3908⟩

end Levine.RankThreeLowCharts.Chart47
