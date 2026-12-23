import Levine.RankThreeLowCharts.Chart219SharedShards.Input
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart219
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move45505 : moveTest 45505 = true := by kernel_check_true
private theorem target45505 : target (flat 45505) = 16644 := of_decide_eq_true (by kernel_check_true)

private theorem move45506 : moveTest 45506 = true := by kernel_check_true
private theorem target45506 : target (flat 45506) = 16644 := of_decide_eq_true (by kernel_check_true)

private theorem move45507 : moveTest 45507 = true := by kernel_check_true
private theorem target45507 : target (flat 45507) = 16644 := of_decide_eq_true (by kernel_check_true)

private theorem move45508 : moveTest 45508 = true := by kernel_check_true
private theorem target45508 : target (flat 45508) = 16644 := of_decide_eq_true (by kernel_check_true)

private theorem move45509 : moveTest 45509 = true := by kernel_check_true
private theorem target45509 : target (flat 45509) = 16624 := of_decide_eq_true (by kernel_check_true)

private theorem move45510 : moveTest 45510 = true := by kernel_check_true
private theorem target45510 : target (flat 45510) = 16623 := of_decide_eq_true (by kernel_check_true)

private theorem move45511 : moveTest 45511 = true := by kernel_check_true
private theorem target45511 : target (flat 45511) = 16642 := of_decide_eq_true (by kernel_check_true)

private theorem move45512 : moveTest 45512 = true := by kernel_check_true
private theorem target45512 : target (flat 45512) = 16642 := of_decide_eq_true (by kernel_check_true)

theorem moves14 (a : ℕ) (lo : 45505 ≤ a) (hi : a < 45513) :
    CheckedAddress a := by
  have choice : a = 45505 ∨ a = 45506 ∨ a = 45507 ∨ a = 45508 ∨ a = 45509 ∨ a = 45510 ∨ a = 45511 ∨ a = 45512 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target45505]
    exact ⟨move45505, price16644⟩
  · unfold CheckedAddress
    rw [target45506]
    exact ⟨move45506, price16644⟩
  · unfold CheckedAddress
    rw [target45507]
    exact ⟨move45507, price16644⟩
  · unfold CheckedAddress
    rw [target45508]
    exact ⟨move45508, price16644⟩
  · unfold CheckedAddress
    rw [target45509]
    exact ⟨move45509, price16624⟩
  · unfold CheckedAddress
    rw [target45510]
    exact ⟨move45510, price16623⟩
  · unfold CheckedAddress
    rw [target45511]
    exact ⟨move45511, price16642⟩
  · unfold CheckedAddress
    rw [target45512]
    exact ⟨move45512, price16642⟩

end Levine.RankThreeLowCharts.Chart219
