import Levine.RankThreeLowCharts.Chart1093LocalShards.Input
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices001
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices002
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices003
import Levine.RankThreeLowCharts.Chart1093LocalShards.Prices004

namespace Levine.RankThreeLowCharts.Chart1093
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move109127 : moveTest 109127 = true := by kernel_check_true
private theorem target109127 : target (flat 109127) = 45843 := of_decide_eq_true (by kernel_check_true)

private theorem move109128 : moveTest 109128 = true := by kernel_check_true
private theorem target109128 : target (flat 109128) = 45843 := of_decide_eq_true (by kernel_check_true)

private theorem move109129 : moveTest 109129 = true := by kernel_check_true
private theorem target109129 : target (flat 109129) = 45844 := of_decide_eq_true (by kernel_check_true)

private theorem move109130 : moveTest 109130 = true := by kernel_check_true
private theorem target109130 : target (flat 109130) = 45844 := of_decide_eq_true (by kernel_check_true)

private theorem move109131 : moveTest 109131 = true := by kernel_check_true
private theorem target109131 : target (flat 109131) = 45840 := of_decide_eq_true (by kernel_check_true)

private theorem move109132 : moveTest 109132 = true := by kernel_check_true
private theorem target109132 : target (flat 109132) = 45840 := of_decide_eq_true (by kernel_check_true)

private theorem move109133 : moveTest 109133 = true := by kernel_check_true
private theorem target109133 : target (flat 109133) = 45838 := of_decide_eq_true (by kernel_check_true)

private theorem move109134 : moveTest 109134 = true := by kernel_check_true
private theorem target109134 : target (flat 109134) = 45838 := of_decide_eq_true (by kernel_check_true)


theorem moves5 (a : ℕ) (lo : 109127 ≤ a) (hi : a < 109135) :
    CheckedAddress a := by
  have choice : a = 109127 ∨ a = 109128 ∨ a = 109129 ∨ a = 109130 ∨ a = 109131 ∨ a = 109132 ∨ a = 109133 ∨ a = 109134 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target109127]
    exact ⟨move109127, price45843, caps45843⟩
  · unfold CheckedAddress
    rw [target109128]
    exact ⟨move109128, price45843, caps45843⟩
  · unfold CheckedAddress
    rw [target109129]
    exact ⟨move109129, price45844, caps45844⟩
  · unfold CheckedAddress
    rw [target109130]
    exact ⟨move109130, price45844, caps45844⟩
  · unfold CheckedAddress
    rw [target109131]
    exact ⟨move109131, price45840, caps45840⟩
  · unfold CheckedAddress
    rw [target109132]
    exact ⟨move109132, price45840, caps45840⟩
  · unfold CheckedAddress
    rw [target109133]
    exact ⟨move109133, price45838, caps45838⟩
  · unfold CheckedAddress
    rw [target109134]
    exact ⟨move109134, price45838, caps45838⟩

end Levine.RankThreeLowCharts.Chart1093
