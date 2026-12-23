import Levine.RankThreeLowCharts.Chart406SharedShards.Input
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart406
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move67390 : moveTest 67390 = true := by kernel_check_true
private theorem target67390 : target (flat 67390) = 23856 := of_decide_eq_true (by kernel_check_true)

private theorem move67391 : moveTest 67391 = true := by kernel_check_true
private theorem target67391 : target (flat 67391) = 23881 := of_decide_eq_true (by kernel_check_true)

private theorem move67392 : moveTest 67392 = true := by kernel_check_true
private theorem target67392 : target (flat 67392) = 23860 := of_decide_eq_true (by kernel_check_true)

private theorem move67393 : moveTest 67393 = true := by kernel_check_true
private theorem target67393 : target (flat 67393) = 23870 := of_decide_eq_true (by kernel_check_true)

private theorem move67394 : moveTest 67394 = true := by kernel_check_true
private theorem target67394 : target (flat 67394) = 23870 := of_decide_eq_true (by kernel_check_true)

private theorem move67395 : moveTest 67395 = true := by kernel_check_true
private theorem target67395 : target (flat 67395) = 23894 := of_decide_eq_true (by kernel_check_true)

private theorem move67396 : moveTest 67396 = true := by kernel_check_true
private theorem target67396 : target (flat 67396) = 23809 := of_decide_eq_true (by kernel_check_true)

private theorem move67397 : moveTest 67397 = true := by kernel_check_true
private theorem target67397 : target (flat 67397) = 23800 := of_decide_eq_true (by kernel_check_true)

private theorem move67398 : moveTest 67398 = true := by kernel_check_true
private theorem target67398 : target (flat 67398) = 23817 := of_decide_eq_true (by kernel_check_true)

private theorem move67399 : moveTest 67399 = true := by kernel_check_true
private theorem target67399 : target (flat 67399) = 23815 := of_decide_eq_true (by kernel_check_true)

private theorem move67400 : moveTest 67400 = true := by kernel_check_true
private theorem target67400 : target (flat 67400) = 23815 := of_decide_eq_true (by kernel_check_true)

private theorem move67401 : moveTest 67401 = true := by kernel_check_true
private theorem target67401 : target (flat 67401) = 23795 := of_decide_eq_true (by kernel_check_true)

private theorem move67402 : moveTest 67402 = true := by kernel_check_true
private theorem target67402 : target (flat 67402) = 23838 := of_decide_eq_true (by kernel_check_true)

private theorem move67403 : moveTest 67403 = true := by kernel_check_true
private theorem target67403 : target (flat 67403) = 23838 := of_decide_eq_true (by kernel_check_true)

private theorem move67404 : moveTest 67404 = true := by kernel_check_true
private theorem target67404 : target (flat 67404) = 23841 := of_decide_eq_true (by kernel_check_true)

private theorem move67405 : moveTest 67405 = true := by kernel_check_true
private theorem target67405 : target (flat 67405) = 23851 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 67390 ≤ a) (hi : a < 67406) :
    CheckedAddress a := by
  have choice : a = 67390 ∨ a = 67391 ∨ a = 67392 ∨ a = 67393 ∨ a = 67394 ∨ a = 67395 ∨ a = 67396 ∨ a = 67397 ∨ a = 67398 ∨ a = 67399 ∨ a = 67400 ∨ a = 67401 ∨ a = 67402 ∨ a = 67403 ∨ a = 67404 ∨ a = 67405 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target67390]
    exact ⟨move67390, price23856⟩
  · unfold CheckedAddress
    rw [target67391]
    exact ⟨move67391, price23881⟩
  · unfold CheckedAddress
    rw [target67392]
    exact ⟨move67392, price23860⟩
  · unfold CheckedAddress
    rw [target67393]
    exact ⟨move67393, price23870⟩
  · unfold CheckedAddress
    rw [target67394]
    exact ⟨move67394, price23870⟩
  · unfold CheckedAddress
    rw [target67395]
    exact ⟨move67395, price23894⟩
  · unfold CheckedAddress
    rw [target67396]
    exact ⟨move67396, price23809⟩
  · unfold CheckedAddress
    rw [target67397]
    exact ⟨move67397, price23800⟩
  · unfold CheckedAddress
    rw [target67398]
    exact ⟨move67398, price23817⟩
  · unfold CheckedAddress
    rw [target67399]
    exact ⟨move67399, price23815⟩
  · unfold CheckedAddress
    rw [target67400]
    exact ⟨move67400, price23815⟩
  · unfold CheckedAddress
    rw [target67401]
    exact ⟨move67401, price23795⟩
  · unfold CheckedAddress
    rw [target67402]
    exact ⟨move67402, price23838⟩
  · unfold CheckedAddress
    rw [target67403]
    exact ⟨move67403, price23838⟩
  · unfold CheckedAddress
    rw [target67404]
    exact ⟨move67404, price23841⟩
  · unfold CheckedAddress
    rw [target67405]
    exact ⟨move67405, price23851⟩

end Levine.RankThreeLowCharts.Chart406
