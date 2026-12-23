import Levine.RankThreeLowCharts.Chart1018SharedShards.Input
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart1018
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move104192 : moveTest 104192 = true := by kernel_check_true
private theorem target104192 : target (flat 104192) = 45010 := of_decide_eq_true (by kernel_check_true)

private theorem move104193 : moveTest 104193 = true := by kernel_check_true
private theorem target104193 : target (flat 104193) = 45012 := of_decide_eq_true (by kernel_check_true)

private theorem move104194 : moveTest 104194 = true := by kernel_check_true
private theorem target104194 : target (flat 104194) = 44980 := of_decide_eq_true (by kernel_check_true)

private theorem move104195 : moveTest 104195 = true := by kernel_check_true
private theorem target104195 : target (flat 104195) = 45015 := of_decide_eq_true (by kernel_check_true)

private theorem move104196 : moveTest 104196 = true := by kernel_check_true
private theorem target104196 : target (flat 104196) = 44986 := of_decide_eq_true (by kernel_check_true)

private theorem move104197 : moveTest 104197 = true := by kernel_check_true
private theorem target104197 : target (flat 104197) = 44962 := of_decide_eq_true (by kernel_check_true)

private theorem move104198 : moveTest 104198 = true := by kernel_check_true
private theorem target104198 : target (flat 104198) = 44986 := of_decide_eq_true (by kernel_check_true)

private theorem move104199 : moveTest 104199 = true := by kernel_check_true
private theorem target104199 : target (flat 104199) = 44962 := of_decide_eq_true (by kernel_check_true)

private theorem move104200 : moveTest 104200 = true := by kernel_check_true
private theorem target104200 : target (flat 104200) = 44989 := of_decide_eq_true (by kernel_check_true)

private theorem move104201 : moveTest 104201 = true := by kernel_check_true
private theorem target104201 : target (flat 104201) = 44989 := of_decide_eq_true (by kernel_check_true)

private theorem move104202 : moveTest 104202 = true := by kernel_check_true
private theorem target104202 : target (flat 104202) = 45000 := of_decide_eq_true (by kernel_check_true)

private theorem move104203 : moveTest 104203 = true := by kernel_check_true
private theorem target104203 : target (flat 104203) = 45001 := of_decide_eq_true (by kernel_check_true)

private theorem move104204 : moveTest 104204 = true := by kernel_check_true
private theorem target104204 : target (flat 104204) = 45001 := of_decide_eq_true (by kernel_check_true)

private theorem move104205 : moveTest 104205 = true := by kernel_check_true
private theorem target104205 : target (flat 104205) = 45000 := of_decide_eq_true (by kernel_check_true)

private theorem move104206 : moveTest 104206 = true := by kernel_check_true
private theorem target104206 : target (flat 104206) = 44991 := of_decide_eq_true (by kernel_check_true)

private theorem move104207 : moveTest 104207 = true := by kernel_check_true
private theorem target104207 : target (flat 104207) = 44969 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 104192 ≤ a) (hi : a < 104208) :
    CheckedAddress a := by
  have choice : a = 104192 ∨ a = 104193 ∨ a = 104194 ∨ a = 104195 ∨ a = 104196 ∨ a = 104197 ∨ a = 104198 ∨ a = 104199 ∨ a = 104200 ∨ a = 104201 ∨ a = 104202 ∨ a = 104203 ∨ a = 104204 ∨ a = 104205 ∨ a = 104206 ∨ a = 104207 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target104192]
    exact ⟨move104192, price45010⟩
  · unfold CheckedAddress
    rw [target104193]
    exact ⟨move104193, price45012⟩
  · unfold CheckedAddress
    rw [target104194]
    exact ⟨move104194, price44980⟩
  · unfold CheckedAddress
    rw [target104195]
    exact ⟨move104195, price45015⟩
  · unfold CheckedAddress
    rw [target104196]
    exact ⟨move104196, price44986⟩
  · unfold CheckedAddress
    rw [target104197]
    exact ⟨move104197, price44962⟩
  · unfold CheckedAddress
    rw [target104198]
    exact ⟨move104198, price44986⟩
  · unfold CheckedAddress
    rw [target104199]
    exact ⟨move104199, price44962⟩
  · unfold CheckedAddress
    rw [target104200]
    exact ⟨move104200, price44989⟩
  · unfold CheckedAddress
    rw [target104201]
    exact ⟨move104201, price44989⟩
  · unfold CheckedAddress
    rw [target104202]
    exact ⟨move104202, price45000⟩
  · unfold CheckedAddress
    rw [target104203]
    exact ⟨move104203, price45001⟩
  · unfold CheckedAddress
    rw [target104204]
    exact ⟨move104204, price45001⟩
  · unfold CheckedAddress
    rw [target104205]
    exact ⟨move104205, price45000⟩
  · unfold CheckedAddress
    rw [target104206]
    exact ⟨move104206, price44991⟩
  · unfold CheckedAddress
    rw [target104207]
    exact ⟨move104207, price44969⟩

end Levine.RankThreeLowCharts.Chart1018
