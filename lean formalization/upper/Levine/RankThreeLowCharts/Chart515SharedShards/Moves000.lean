import Levine.RankThreeLowCharts.Chart515SharedShards.Input
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart515
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80818 : moveTest 80818 = true := by kernel_check_true
private theorem target80818 : target (flat 80818) = 30903 := of_decide_eq_true (by kernel_check_true)

private theorem move80819 : moveTest 80819 = true := by kernel_check_true
private theorem target80819 : target (flat 80819) = 30927 := of_decide_eq_true (by kernel_check_true)

private theorem move80820 : moveTest 80820 = true := by kernel_check_true
private theorem target80820 : target (flat 80820) = 30907 := of_decide_eq_true (by kernel_check_true)

private theorem move80821 : moveTest 80821 = true := by kernel_check_true
private theorem target80821 : target (flat 80821) = 30911 := of_decide_eq_true (by kernel_check_true)

private theorem move80822 : moveTest 80822 = true := by kernel_check_true
private theorem target80822 : target (flat 80822) = 30900 := of_decide_eq_true (by kernel_check_true)

private theorem move80823 : moveTest 80823 = true := by kernel_check_true
private theorem target80823 : target (flat 80823) = 30899 := of_decide_eq_true (by kernel_check_true)

private theorem move80824 : moveTest 80824 = true := by kernel_check_true
private theorem target80824 : target (flat 80824) = 30924 := of_decide_eq_true (by kernel_check_true)

private theorem move80825 : moveTest 80825 = true := by kernel_check_true
private theorem target80825 : target (flat 80825) = 30910 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 80818 ≤ a) (hi : a < 80826) :
    CheckedAddress a := by
  have choice : a = 80818 ∨ a = 80819 ∨ a = 80820 ∨ a = 80821 ∨ a = 80822 ∨ a = 80823 ∨ a = 80824 ∨ a = 80825 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80818]
    exact ⟨move80818, price30903⟩
  · unfold CheckedAddress
    rw [target80819]
    exact ⟨move80819, price30927⟩
  · unfold CheckedAddress
    rw [target80820]
    exact ⟨move80820, price30907⟩
  · unfold CheckedAddress
    rw [target80821]
    exact ⟨move80821, price30911⟩
  · unfold CheckedAddress
    rw [target80822]
    exact ⟨move80822, price30900⟩
  · unfold CheckedAddress
    rw [target80823]
    exact ⟨move80823, price30899⟩
  · unfold CheckedAddress
    rw [target80824]
    exact ⟨move80824, price30924⟩
  · unfold CheckedAddress
    rw [target80825]
    exact ⟨move80825, price30910⟩

end Levine.RankThreeLowCharts.Chart515
