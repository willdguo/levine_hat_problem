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
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart1018
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move104144 : moveTest 104144 = true := by kernel_check_true
private theorem target104144 : target (flat 104144) = 44970 := of_decide_eq_true (by kernel_check_true)

private theorem move104145 : moveTest 104145 = true := by kernel_check_true
private theorem target104145 : target (flat 104145) = 45011 := of_decide_eq_true (by kernel_check_true)

private theorem move104146 : moveTest 104146 = true := by kernel_check_true
private theorem target104146 : target (flat 104146) = 44982 := of_decide_eq_true (by kernel_check_true)

private theorem move104147 : moveTest 104147 = true := by kernel_check_true
private theorem target104147 : target (flat 104147) = 45014 := of_decide_eq_true (by kernel_check_true)

private theorem move104148 : moveTest 104148 = true := by kernel_check_true
private theorem target104148 : target (flat 104148) = 44982 := of_decide_eq_true (by kernel_check_true)

private theorem move104149 : moveTest 104149 = true := by kernel_check_true
private theorem target104149 : target (flat 104149) = 44962 := of_decide_eq_true (by kernel_check_true)

private theorem move104150 : moveTest 104150 = true := by kernel_check_true
private theorem target104150 : target (flat 104150) = 44986 := of_decide_eq_true (by kernel_check_true)

private theorem move104151 : moveTest 104151 = true := by kernel_check_true
private theorem target104151 : target (flat 104151) = 44985 := of_decide_eq_true (by kernel_check_true)

private theorem move104152 : moveTest 104152 = true := by kernel_check_true
private theorem target104152 : target (flat 104152) = 45016 := of_decide_eq_true (by kernel_check_true)

private theorem move104153 : moveTest 104153 = true := by kernel_check_true
private theorem target104153 : target (flat 104153) = 44989 := of_decide_eq_true (by kernel_check_true)

private theorem move104154 : moveTest 104154 = true := by kernel_check_true
private theorem target104154 : target (flat 104154) = 45025 := of_decide_eq_true (by kernel_check_true)

private theorem move104155 : moveTest 104155 = true := by kernel_check_true
private theorem target104155 : target (flat 104155) = 45024 := of_decide_eq_true (by kernel_check_true)

private theorem move104156 : moveTest 104156 = true := by kernel_check_true
private theorem target104156 : target (flat 104156) = 45000 := of_decide_eq_true (by kernel_check_true)

private theorem move104157 : moveTest 104157 = true := by kernel_check_true
private theorem target104157 : target (flat 104157) = 45026 := of_decide_eq_true (by kernel_check_true)

private theorem move104158 : moveTest 104158 = true := by kernel_check_true
private theorem target104158 : target (flat 104158) = 45001 := of_decide_eq_true (by kernel_check_true)

private theorem move104159 : moveTest 104159 = true := by kernel_check_true
private theorem target104159 : target (flat 104159) = 44993 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 104144 ≤ a) (hi : a < 104160) :
    CheckedAddress a := by
  have choice : a = 104144 ∨ a = 104145 ∨ a = 104146 ∨ a = 104147 ∨ a = 104148 ∨ a = 104149 ∨ a = 104150 ∨ a = 104151 ∨ a = 104152 ∨ a = 104153 ∨ a = 104154 ∨ a = 104155 ∨ a = 104156 ∨ a = 104157 ∨ a = 104158 ∨ a = 104159 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target104144]
    exact ⟨move104144, price44970⟩
  · unfold CheckedAddress
    rw [target104145]
    exact ⟨move104145, price45011⟩
  · unfold CheckedAddress
    rw [target104146]
    exact ⟨move104146, price44982⟩
  · unfold CheckedAddress
    rw [target104147]
    exact ⟨move104147, price45014⟩
  · unfold CheckedAddress
    rw [target104148]
    exact ⟨move104148, price44982⟩
  · unfold CheckedAddress
    rw [target104149]
    exact ⟨move104149, price44962⟩
  · unfold CheckedAddress
    rw [target104150]
    exact ⟨move104150, price44986⟩
  · unfold CheckedAddress
    rw [target104151]
    exact ⟨move104151, price44985⟩
  · unfold CheckedAddress
    rw [target104152]
    exact ⟨move104152, price45016⟩
  · unfold CheckedAddress
    rw [target104153]
    exact ⟨move104153, price44989⟩
  · unfold CheckedAddress
    rw [target104154]
    exact ⟨move104154, price45025⟩
  · unfold CheckedAddress
    rw [target104155]
    exact ⟨move104155, price45024⟩
  · unfold CheckedAddress
    rw [target104156]
    exact ⟨move104156, price45000⟩
  · unfold CheckedAddress
    rw [target104157]
    exact ⟨move104157, price45026⟩
  · unfold CheckedAddress
    rw [target104158]
    exact ⟨move104158, price45001⟩
  · unfold CheckedAddress
    rw [target104159]
    exact ⟨move104159, price44993⟩

end Levine.RankThreeLowCharts.Chart1018
