import Levine.RankThreeLowCharts.Chart1018SharedShards.Input
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart1018
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move104160 : moveTest 104160 = true := by kernel_check_true
private theorem target104160 : target (flat 104160) = 44961 := of_decide_eq_true (by kernel_check_true)

private theorem move104161 : moveTest 104161 = true := by kernel_check_true
private theorem target104161 : target (flat 104161) = 44983 := of_decide_eq_true (by kernel_check_true)

private theorem move104162 : moveTest 104162 = true := by kernel_check_true
private theorem target104162 : target (flat 104162) = 44984 := of_decide_eq_true (by kernel_check_true)

private theorem move104163 : moveTest 104163 = true := by kernel_check_true
private theorem target104163 : target (flat 104163) = 44988 := of_decide_eq_true (by kernel_check_true)

private theorem move104164 : moveTest 104164 = true := by kernel_check_true
private theorem target104164 : target (flat 104164) = 44999 := of_decide_eq_true (by kernel_check_true)

private theorem move104165 : moveTest 104165 = true := by kernel_check_true
private theorem target104165 : target (flat 104165) = 44995 := of_decide_eq_true (by kernel_check_true)

private theorem move104166 : moveTest 104166 = true := by kernel_check_true
private theorem target104166 : target (flat 104166) = 44998 := of_decide_eq_true (by kernel_check_true)

private theorem move104167 : moveTest 104167 = true := by kernel_check_true
private theorem target104167 : target (flat 104167) = 45011 := of_decide_eq_true (by kernel_check_true)

private theorem move104168 : moveTest 104168 = true := by kernel_check_true
private theorem target104168 : target (flat 104168) = 44986 := of_decide_eq_true (by kernel_check_true)

private theorem move104169 : moveTest 104169 = true := by kernel_check_true
private theorem target104169 : target (flat 104169) = 44970 := of_decide_eq_true (by kernel_check_true)

private theorem move104170 : moveTest 104170 = true := by kernel_check_true
private theorem target104170 : target (flat 104170) = 45011 := of_decide_eq_true (by kernel_check_true)

private theorem move104171 : moveTest 104171 = true := by kernel_check_true
private theorem target104171 : target (flat 104171) = 44982 := of_decide_eq_true (by kernel_check_true)

private theorem move104172 : moveTest 104172 = true := by kernel_check_true
private theorem target104172 : target (flat 104172) = 45014 := of_decide_eq_true (by kernel_check_true)

private theorem move104173 : moveTest 104173 = true := by kernel_check_true
private theorem target104173 : target (flat 104173) = 44982 := of_decide_eq_true (by kernel_check_true)

private theorem move104174 : moveTest 104174 = true := by kernel_check_true
private theorem target104174 : target (flat 104174) = 44979 := of_decide_eq_true (by kernel_check_true)

private theorem move104175 : moveTest 104175 = true := by kernel_check_true
private theorem target104175 : target (flat 104175) = 44962 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 104160 ≤ a) (hi : a < 104176) :
    CheckedAddress a := by
  have choice : a = 104160 ∨ a = 104161 ∨ a = 104162 ∨ a = 104163 ∨ a = 104164 ∨ a = 104165 ∨ a = 104166 ∨ a = 104167 ∨ a = 104168 ∨ a = 104169 ∨ a = 104170 ∨ a = 104171 ∨ a = 104172 ∨ a = 104173 ∨ a = 104174 ∨ a = 104175 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target104160]
    exact ⟨move104160, price44961⟩
  · unfold CheckedAddress
    rw [target104161]
    exact ⟨move104161, price44983⟩
  · unfold CheckedAddress
    rw [target104162]
    exact ⟨move104162, price44984⟩
  · unfold CheckedAddress
    rw [target104163]
    exact ⟨move104163, price44988⟩
  · unfold CheckedAddress
    rw [target104164]
    exact ⟨move104164, price44999⟩
  · unfold CheckedAddress
    rw [target104165]
    exact ⟨move104165, price44995⟩
  · unfold CheckedAddress
    rw [target104166]
    exact ⟨move104166, price44998⟩
  · unfold CheckedAddress
    rw [target104167]
    exact ⟨move104167, price45011⟩
  · unfold CheckedAddress
    rw [target104168]
    exact ⟨move104168, price44986⟩
  · unfold CheckedAddress
    rw [target104169]
    exact ⟨move104169, price44970⟩
  · unfold CheckedAddress
    rw [target104170]
    exact ⟨move104170, price45011⟩
  · unfold CheckedAddress
    rw [target104171]
    exact ⟨move104171, price44982⟩
  · unfold CheckedAddress
    rw [target104172]
    exact ⟨move104172, price45014⟩
  · unfold CheckedAddress
    rw [target104173]
    exact ⟨move104173, price44982⟩
  · unfold CheckedAddress
    rw [target104174]
    exact ⟨move104174, price44979⟩
  · unfold CheckedAddress
    rw [target104175]
    exact ⟨move104175, price44962⟩

end Levine.RankThreeLowCharts.Chart1018
