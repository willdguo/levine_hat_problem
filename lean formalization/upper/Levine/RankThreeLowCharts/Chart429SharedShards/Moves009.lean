import Levine.RankThreeLowCharts.Chart429SharedShards.Input
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart429
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68811 : moveTest 68811 = true := by kernel_check_true
private theorem target68811 : target (flat 68811) = 24174 := of_decide_eq_true (by kernel_check_true)

private theorem move68812 : moveTest 68812 = true := by kernel_check_true
private theorem target68812 : target (flat 68812) = 24185 := of_decide_eq_true (by kernel_check_true)

private theorem move68813 : moveTest 68813 = true := by kernel_check_true
private theorem target68813 : target (flat 68813) = 24173 := of_decide_eq_true (by kernel_check_true)

private theorem move68814 : moveTest 68814 = true := by kernel_check_true
private theorem target68814 : target (flat 68814) = 24184 := of_decide_eq_true (by kernel_check_true)

private theorem move68815 : moveTest 68815 = true := by kernel_check_true
private theorem target68815 : target (flat 68815) = 24187 := of_decide_eq_true (by kernel_check_true)

private theorem move68816 : moveTest 68816 = true := by kernel_check_true
private theorem target68816 : target (flat 68816) = 24191 := of_decide_eq_true (by kernel_check_true)

private theorem move68817 : moveTest 68817 = true := by kernel_check_true
private theorem target68817 : target (flat 68817) = 24136 := of_decide_eq_true (by kernel_check_true)

private theorem move68818 : moveTest 68818 = true := by kernel_check_true
private theorem target68818 : target (flat 68818) = 24154 := of_decide_eq_true (by kernel_check_true)

private theorem move68819 : moveTest 68819 = true := by kernel_check_true
private theorem target68819 : target (flat 68819) = 24172 := of_decide_eq_true (by kernel_check_true)

private theorem move68820 : moveTest 68820 = true := by kernel_check_true
private theorem target68820 : target (flat 68820) = 24188 := of_decide_eq_true (by kernel_check_true)

private theorem move68821 : moveTest 68821 = true := by kernel_check_true
private theorem target68821 : target (flat 68821) = 24165 := of_decide_eq_true (by kernel_check_true)

private theorem move68822 : moveTest 68822 = true := by kernel_check_true
private theorem target68822 : target (flat 68822) = 24192 := of_decide_eq_true (by kernel_check_true)

private theorem move68823 : moveTest 68823 = true := by kernel_check_true
private theorem target68823 : target (flat 68823) = 24131 := of_decide_eq_true (by kernel_check_true)

private theorem move68824 : moveTest 68824 = true := by kernel_check_true
private theorem target68824 : target (flat 68824) = 24148 := of_decide_eq_true (by kernel_check_true)

private theorem move68825 : moveTest 68825 = true := by kernel_check_true
private theorem target68825 : target (flat 68825) = 24162 := of_decide_eq_true (by kernel_check_true)

private theorem move68826 : moveTest 68826 = true := by kernel_check_true
private theorem target68826 : target (flat 68826) = 24186 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 68811 ≤ a) (hi : a < 68827) :
    CheckedAddress a := by
  have choice : a = 68811 ∨ a = 68812 ∨ a = 68813 ∨ a = 68814 ∨ a = 68815 ∨ a = 68816 ∨ a = 68817 ∨ a = 68818 ∨ a = 68819 ∨ a = 68820 ∨ a = 68821 ∨ a = 68822 ∨ a = 68823 ∨ a = 68824 ∨ a = 68825 ∨ a = 68826 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68811]
    exact ⟨move68811, price24174⟩
  · unfold CheckedAddress
    rw [target68812]
    exact ⟨move68812, price24185⟩
  · unfold CheckedAddress
    rw [target68813]
    exact ⟨move68813, price24173⟩
  · unfold CheckedAddress
    rw [target68814]
    exact ⟨move68814, price24184⟩
  · unfold CheckedAddress
    rw [target68815]
    exact ⟨move68815, price24187⟩
  · unfold CheckedAddress
    rw [target68816]
    exact ⟨move68816, price24191⟩
  · unfold CheckedAddress
    rw [target68817]
    exact ⟨move68817, price24136⟩
  · unfold CheckedAddress
    rw [target68818]
    exact ⟨move68818, price24154⟩
  · unfold CheckedAddress
    rw [target68819]
    exact ⟨move68819, price24172⟩
  · unfold CheckedAddress
    rw [target68820]
    exact ⟨move68820, price24188⟩
  · unfold CheckedAddress
    rw [target68821]
    exact ⟨move68821, price24165⟩
  · unfold CheckedAddress
    rw [target68822]
    exact ⟨move68822, price24192⟩
  · unfold CheckedAddress
    rw [target68823]
    exact ⟨move68823, price24131⟩
  · unfold CheckedAddress
    rw [target68824]
    exact ⟨move68824, price24148⟩
  · unfold CheckedAddress
    rw [target68825]
    exact ⟨move68825, price24162⟩
  · unfold CheckedAddress
    rw [target68826]
    exact ⟨move68826, price24186⟩

end Levine.RankThreeLowCharts.Chart429
