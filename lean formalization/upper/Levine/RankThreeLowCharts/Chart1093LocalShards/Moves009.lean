import Levine.RankThreeLowCharts.Chart1093LocalShards.Input
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices000
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices001
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices003
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices004

namespace Levine.RankThreeLowCharts.Chart1093
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move109159 : moveTest 109159 = true := by kernel_check_true
private theorem target109159 : target (flat 109159) = 45839 := of_decide_eq_true (by kernel_check_true)

private theorem move109160 : moveTest 109160 = true := by kernel_check_true
private theorem target109160 : target (flat 109160) = 45839 := of_decide_eq_true (by kernel_check_true)

private theorem move109161 : moveTest 109161 = true := by kernel_check_true
private theorem target109161 : target (flat 109161) = 45839 := of_decide_eq_true (by kernel_check_true)

private theorem move109162 : moveTest 109162 = true := by kernel_check_true
private theorem target109162 : target (flat 109162) = 45837 := of_decide_eq_true (by kernel_check_true)

private theorem move109163 : moveTest 109163 = true := by kernel_check_true
private theorem target109163 : target (flat 109163) = 45837 := of_decide_eq_true (by kernel_check_true)

private theorem move109164 : moveTest 109164 = true := by kernel_check_true
private theorem target109164 : target (flat 109164) = 45837 := of_decide_eq_true (by kernel_check_true)

private theorem move109165 : moveTest 109165 = true := by kernel_check_true
private theorem target109165 : target (flat 109165) = 45844 := of_decide_eq_true (by kernel_check_true)

private theorem move109166 : moveTest 109166 = true := by kernel_check_true
private theorem target109166 : target (flat 109166) = 45843 := of_decide_eq_true (by kernel_check_true)


theorem moves9 (a : ℕ) (lo : 109159 ≤ a) (hi : a < 109167) :
    CheckedAddress a := by
  have choice : a = 109159 ∨ a = 109160 ∨ a = 109161 ∨ a = 109162 ∨ a = 109163 ∨ a = 109164 ∨ a = 109165 ∨ a = 109166 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target109159]
    exact ⟨move109159, price45839, caps45839⟩
  · unfold CheckedAddress
    rw [target109160]
    exact ⟨move109160, price45839, caps45839⟩
  · unfold CheckedAddress
    rw [target109161]
    exact ⟨move109161, price45839, caps45839⟩
  · unfold CheckedAddress
    rw [target109162]
    exact ⟨move109162, price45837, caps45837⟩
  · unfold CheckedAddress
    rw [target109163]
    exact ⟨move109163, price45837, caps45837⟩
  · unfold CheckedAddress
    rw [target109164]
    exact ⟨move109164, price45837, caps45837⟩
  · unfold CheckedAddress
    rw [target109165]
    exact ⟨move109165, price45844, caps45844⟩
  · unfold CheckedAddress
    rw [target109166]
    exact ⟨move109166, price45843, caps45843⟩

end Levine.RankThreeLowCharts.Chart1093
