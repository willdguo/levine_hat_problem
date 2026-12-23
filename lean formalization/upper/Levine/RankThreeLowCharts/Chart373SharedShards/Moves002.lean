import Levine.RankThreeLowCharts.Chart373SharedShards.Input
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart373SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart373
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move65395 : moveTest 65395 = true := by kernel_check_true
private theorem target65395 : target (flat 65395) = 22639 := of_decide_eq_true (by kernel_check_true)

private theorem move65396 : moveTest 65396 = true := by kernel_check_true
private theorem target65396 : target (flat 65396) = 22620 := of_decide_eq_true (by kernel_check_true)

private theorem move65397 : moveTest 65397 = true := by kernel_check_true
private theorem target65397 : target (flat 65397) = 22630 := of_decide_eq_true (by kernel_check_true)

private theorem move65398 : moveTest 65398 = true := by kernel_check_true
private theorem target65398 : target (flat 65398) = 22634 := of_decide_eq_true (by kernel_check_true)

private theorem move65399 : moveTest 65399 = true := by kernel_check_true
private theorem target65399 : target (flat 65399) = 22588 := of_decide_eq_true (by kernel_check_true)

private theorem move65400 : moveTest 65400 = true := by kernel_check_true
private theorem target65400 : target (flat 65400) = 22592 := of_decide_eq_true (by kernel_check_true)

private theorem move65401 : moveTest 65401 = true := by kernel_check_true
private theorem target65401 : target (flat 65401) = 22644 := of_decide_eq_true (by kernel_check_true)

private theorem move65402 : moveTest 65402 = true := by kernel_check_true
private theorem target65402 : target (flat 65402) = 22632 := of_decide_eq_true (by kernel_check_true)

private theorem move65403 : moveTest 65403 = true := by kernel_check_true
private theorem target65403 : target (flat 65403) = 22627 := of_decide_eq_true (by kernel_check_true)

private theorem move65404 : moveTest 65404 = true := by kernel_check_true
private theorem target65404 : target (flat 65404) = 22594 := of_decide_eq_true (by kernel_check_true)

private theorem move65405 : moveTest 65405 = true := by kernel_check_true
private theorem target65405 : target (flat 65405) = 22611 := of_decide_eq_true (by kernel_check_true)

private theorem move65406 : moveTest 65406 = true := by kernel_check_true
private theorem target65406 : target (flat 65406) = 22590 := of_decide_eq_true (by kernel_check_true)

private theorem move65407 : moveTest 65407 = true := by kernel_check_true
private theorem target65407 : target (flat 65407) = 22610 := of_decide_eq_true (by kernel_check_true)

private theorem move65408 : moveTest 65408 = true := by kernel_check_true
private theorem target65408 : target (flat 65408) = 22604 := of_decide_eq_true (by kernel_check_true)

private theorem move65409 : moveTest 65409 = true := by kernel_check_true
private theorem target65409 : target (flat 65409) = 22651 := of_decide_eq_true (by kernel_check_true)

private theorem move65410 : moveTest 65410 = true := by kernel_check_true
private theorem target65410 : target (flat 65410) = 22639 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 65395 ≤ a) (hi : a < 65411) :
    CheckedAddress a := by
  have choice : a = 65395 ∨ a = 65396 ∨ a = 65397 ∨ a = 65398 ∨ a = 65399 ∨ a = 65400 ∨ a = 65401 ∨ a = 65402 ∨ a = 65403 ∨ a = 65404 ∨ a = 65405 ∨ a = 65406 ∨ a = 65407 ∨ a = 65408 ∨ a = 65409 ∨ a = 65410 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target65395]
    exact ⟨move65395, price22639⟩
  · unfold CheckedAddress
    rw [target65396]
    exact ⟨move65396, price22620⟩
  · unfold CheckedAddress
    rw [target65397]
    exact ⟨move65397, price22630⟩
  · unfold CheckedAddress
    rw [target65398]
    exact ⟨move65398, price22634⟩
  · unfold CheckedAddress
    rw [target65399]
    exact ⟨move65399, price22588⟩
  · unfold CheckedAddress
    rw [target65400]
    exact ⟨move65400, price22592⟩
  · unfold CheckedAddress
    rw [target65401]
    exact ⟨move65401, price22644⟩
  · unfold CheckedAddress
    rw [target65402]
    exact ⟨move65402, price22632⟩
  · unfold CheckedAddress
    rw [target65403]
    exact ⟨move65403, price22627⟩
  · unfold CheckedAddress
    rw [target65404]
    exact ⟨move65404, price22594⟩
  · unfold CheckedAddress
    rw [target65405]
    exact ⟨move65405, price22611⟩
  · unfold CheckedAddress
    rw [target65406]
    exact ⟨move65406, price22590⟩
  · unfold CheckedAddress
    rw [target65407]
    exact ⟨move65407, price22610⟩
  · unfold CheckedAddress
    rw [target65408]
    exact ⟨move65408, price22604⟩
  · unfold CheckedAddress
    rw [target65409]
    exact ⟨move65409, price22651⟩
  · unfold CheckedAddress
    rw [target65410]
    exact ⟨move65410, price22639⟩

end Levine.RankThreeLowCharts.Chart373
