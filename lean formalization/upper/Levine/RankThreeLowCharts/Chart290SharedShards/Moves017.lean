import Levine.RankThreeLowCharts.Chart290SharedShards.Input
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart290
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move58345 : moveTest 58345 = true := by kernel_check_true
private theorem target58345 : target (flat 58345) = 19163 := of_decide_eq_true (by kernel_check_true)

private theorem move58346 : moveTest 58346 = true := by kernel_check_true
private theorem target58346 : target (flat 58346) = 19145 := of_decide_eq_true (by kernel_check_true)

private theorem move58347 : moveTest 58347 = true := by kernel_check_true
private theorem target58347 : target (flat 58347) = 19160 := of_decide_eq_true (by kernel_check_true)

private theorem move58348 : moveTest 58348 = true := by kernel_check_true
private theorem target58348 : target (flat 58348) = 19160 := of_decide_eq_true (by kernel_check_true)

private theorem move58349 : moveTest 58349 = true := by kernel_check_true
private theorem target58349 : target (flat 58349) = 19153 := of_decide_eq_true (by kernel_check_true)

private theorem move58350 : moveTest 58350 = true := by kernel_check_true
private theorem target58350 : target (flat 58350) = 19153 := of_decide_eq_true (by kernel_check_true)

private theorem move58351 : moveTest 58351 = true := by kernel_check_true
private theorem target58351 : target (flat 58351) = 19152 := of_decide_eq_true (by kernel_check_true)

private theorem move58352 : moveTest 58352 = true := by kernel_check_true
private theorem target58352 : target (flat 58352) = 19144 := of_decide_eq_true (by kernel_check_true)


theorem moves17 (a : ℕ) (lo : 58345 ≤ a) (hi : a < 58353) :
    CheckedAddress a := by
  have choice : a = 58345 ∨ a = 58346 ∨ a = 58347 ∨ a = 58348 ∨ a = 58349 ∨ a = 58350 ∨ a = 58351 ∨ a = 58352 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target58345]
    exact ⟨move58345, price19163⟩
  · unfold CheckedAddress
    rw [target58346]
    exact ⟨move58346, price19145⟩
  · unfold CheckedAddress
    rw [target58347]
    exact ⟨move58347, price19160⟩
  · unfold CheckedAddress
    rw [target58348]
    exact ⟨move58348, price19160⟩
  · unfold CheckedAddress
    rw [target58349]
    exact ⟨move58349, price19153⟩
  · unfold CheckedAddress
    rw [target58350]
    exact ⟨move58350, price19153⟩
  · unfold CheckedAddress
    rw [target58351]
    exact ⟨move58351, price19152⟩
  · unfold CheckedAddress
    rw [target58352]
    exact ⟨move58352, price19144⟩

end Levine.RankThreeLowCharts.Chart290
