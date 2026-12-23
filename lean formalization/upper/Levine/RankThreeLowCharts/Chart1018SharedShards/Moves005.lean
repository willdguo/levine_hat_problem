import Levine.RankThreeLowCharts.Chart1018SharedShards.Input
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

private theorem move104176 : moveTest 104176 = true := by kernel_check_true
private theorem target104176 : target (flat 104176) = 44985 := of_decide_eq_true (by kernel_check_true)

private theorem move104177 : moveTest 104177 = true := by kernel_check_true
private theorem target104177 : target (flat 104177) = 45016 := of_decide_eq_true (by kernel_check_true)

private theorem move104178 : moveTest 104178 = true := by kernel_check_true
private theorem target104178 : target (flat 104178) = 44989 := of_decide_eq_true (by kernel_check_true)

private theorem move104179 : moveTest 104179 = true := by kernel_check_true
private theorem target104179 : target (flat 104179) = 45024 := of_decide_eq_true (by kernel_check_true)

private theorem move104180 : moveTest 104180 = true := by kernel_check_true
private theorem target104180 : target (flat 104180) = 45026 := of_decide_eq_true (by kernel_check_true)

private theorem move104181 : moveTest 104181 = true := by kernel_check_true
private theorem target104181 : target (flat 104181) = 45025 := of_decide_eq_true (by kernel_check_true)

private theorem move104182 : moveTest 104182 = true := by kernel_check_true
private theorem target104182 : target (flat 104182) = 45001 := of_decide_eq_true (by kernel_check_true)

private theorem move104183 : moveTest 104183 = true := by kernel_check_true
private theorem target104183 : target (flat 104183) = 45000 := of_decide_eq_true (by kernel_check_true)

private theorem move104184 : moveTest 104184 = true := by kernel_check_true
private theorem target104184 : target (flat 104184) = 45009 := of_decide_eq_true (by kernel_check_true)

private theorem move104185 : moveTest 104185 = true := by kernel_check_true
private theorem target104185 : target (flat 104185) = 44990 := of_decide_eq_true (by kernel_check_true)

private theorem move104186 : moveTest 104186 = true := by kernel_check_true
private theorem target104186 : target (flat 104186) = 44990 := of_decide_eq_true (by kernel_check_true)

private theorem move104187 : moveTest 104187 = true := by kernel_check_true
private theorem target104187 : target (flat 104187) = 44968 := of_decide_eq_true (by kernel_check_true)

private theorem move104188 : moveTest 104188 = true := by kernel_check_true
private theorem target104188 : target (flat 104188) = 45009 := of_decide_eq_true (by kernel_check_true)

private theorem move104189 : moveTest 104189 = true := by kernel_check_true
private theorem target104189 : target (flat 104189) = 44984 := of_decide_eq_true (by kernel_check_true)

private theorem move104190 : moveTest 104190 = true := by kernel_check_true
private theorem target104190 : target (flat 104190) = 44984 := of_decide_eq_true (by kernel_check_true)

private theorem move104191 : moveTest 104191 = true := by kernel_check_true
private theorem target104191 : target (flat 104191) = 44980 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 104176 ≤ a) (hi : a < 104192) :
    CheckedAddress a := by
  have choice : a = 104176 ∨ a = 104177 ∨ a = 104178 ∨ a = 104179 ∨ a = 104180 ∨ a = 104181 ∨ a = 104182 ∨ a = 104183 ∨ a = 104184 ∨ a = 104185 ∨ a = 104186 ∨ a = 104187 ∨ a = 104188 ∨ a = 104189 ∨ a = 104190 ∨ a = 104191 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target104176]
    exact ⟨move104176, price44985⟩
  · unfold CheckedAddress
    rw [target104177]
    exact ⟨move104177, price45016⟩
  · unfold CheckedAddress
    rw [target104178]
    exact ⟨move104178, price44989⟩
  · unfold CheckedAddress
    rw [target104179]
    exact ⟨move104179, price45024⟩
  · unfold CheckedAddress
    rw [target104180]
    exact ⟨move104180, price45026⟩
  · unfold CheckedAddress
    rw [target104181]
    exact ⟨move104181, price45025⟩
  · unfold CheckedAddress
    rw [target104182]
    exact ⟨move104182, price45001⟩
  · unfold CheckedAddress
    rw [target104183]
    exact ⟨move104183, price45000⟩
  · unfold CheckedAddress
    rw [target104184]
    exact ⟨move104184, price45009⟩
  · unfold CheckedAddress
    rw [target104185]
    exact ⟨move104185, price44990⟩
  · unfold CheckedAddress
    rw [target104186]
    exact ⟨move104186, price44990⟩
  · unfold CheckedAddress
    rw [target104187]
    exact ⟨move104187, price44968⟩
  · unfold CheckedAddress
    rw [target104188]
    exact ⟨move104188, price45009⟩
  · unfold CheckedAddress
    rw [target104189]
    exact ⟨move104189, price44984⟩
  · unfold CheckedAddress
    rw [target104190]
    exact ⟨move104190, price44984⟩
  · unfold CheckedAddress
    rw [target104191]
    exact ⟨move104191, price44980⟩

end Levine.RankThreeLowCharts.Chart1018
