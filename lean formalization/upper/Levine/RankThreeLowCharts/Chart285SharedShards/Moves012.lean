import Levine.RankThreeLowCharts.Chart285SharedShards.Input
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart285
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57423 : moveTest 57423 = true := by kernel_check_true
private theorem target57423 : target (flat 57423) = 18993 := of_decide_eq_true (by kernel_check_true)

private theorem move57424 : moveTest 57424 = true := by kernel_check_true
private theorem target57424 : target (flat 57424) = 19015 := of_decide_eq_true (by kernel_check_true)

private theorem move57425 : moveTest 57425 = true := by kernel_check_true
private theorem target57425 : target (flat 57425) = 19015 := of_decide_eq_true (by kernel_check_true)

private theorem move57426 : moveTest 57426 = true := by kernel_check_true
private theorem target57426 : target (flat 57426) = 19012 := of_decide_eq_true (by kernel_check_true)

private theorem move57427 : moveTest 57427 = true := by kernel_check_true
private theorem target57427 : target (flat 57427) = 19012 := of_decide_eq_true (by kernel_check_true)

private theorem move57428 : moveTest 57428 = true := by kernel_check_true
private theorem target57428 : target (flat 57428) = 18999 := of_decide_eq_true (by kernel_check_true)

private theorem move57429 : moveTest 57429 = true := by kernel_check_true
private theorem target57429 : target (flat 57429) = 18999 := of_decide_eq_true (by kernel_check_true)

private theorem move57430 : moveTest 57430 = true := by kernel_check_true
private theorem target57430 : target (flat 57430) = 19015 := of_decide_eq_true (by kernel_check_true)

theorem moves12 (a : ℕ) (lo : 57423 ≤ a) (hi : a < 57431) :
    CheckedAddress a := by
  have choice : a = 57423 ∨ a = 57424 ∨ a = 57425 ∨ a = 57426 ∨ a = 57427 ∨ a = 57428 ∨ a = 57429 ∨ a = 57430 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57423]
    exact ⟨move57423, price18993⟩
  · unfold CheckedAddress
    rw [target57424]
    exact ⟨move57424, price19015⟩
  · unfold CheckedAddress
    rw [target57425]
    exact ⟨move57425, price19015⟩
  · unfold CheckedAddress
    rw [target57426]
    exact ⟨move57426, price19012⟩
  · unfold CheckedAddress
    rw [target57427]
    exact ⟨move57427, price19012⟩
  · unfold CheckedAddress
    rw [target57428]
    exact ⟨move57428, price18999⟩
  · unfold CheckedAddress
    rw [target57429]
    exact ⟨move57429, price18999⟩
  · unfold CheckedAddress
    rw [target57430]
    exact ⟨move57430, price19015⟩

end Levine.RankThreeLowCharts.Chart285
