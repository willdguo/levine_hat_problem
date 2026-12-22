import Levine.RankThreeLowCharts.Chart290SharedShards.Input
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart290
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move58313 : moveTest 58313 = true := by kernel_check_true
private theorem target58313 : target (flat 58313) = 19157 := of_decide_eq_true (by kernel_check_true)

private theorem move58314 : moveTest 58314 = true := by kernel_check_true
private theorem target58314 : target (flat 58314) = 19158 := of_decide_eq_true (by kernel_check_true)

private theorem move58315 : moveTest 58315 = true := by kernel_check_true
private theorem target58315 : target (flat 58315) = 19146 := of_decide_eq_true (by kernel_check_true)

private theorem move58316 : moveTest 58316 = true := by kernel_check_true
private theorem target58316 : target (flat 58316) = 19150 := of_decide_eq_true (by kernel_check_true)

private theorem move58317 : moveTest 58317 = true := by kernel_check_true
private theorem target58317 : target (flat 58317) = 19150 := of_decide_eq_true (by kernel_check_true)

private theorem move58318 : moveTest 58318 = true := by kernel_check_true
private theorem target58318 : target (flat 58318) = 19154 := of_decide_eq_true (by kernel_check_true)

private theorem move58319 : moveTest 58319 = true := by kernel_check_true
private theorem target58319 : target (flat 58319) = 19154 := of_decide_eq_true (by kernel_check_true)

private theorem move58320 : moveTest 58320 = true := by kernel_check_true
private theorem target58320 : target (flat 58320) = 19149 := of_decide_eq_true (by kernel_check_true)


theorem moves13 (a : ℕ) (lo : 58313 ≤ a) (hi : a < 58321) :
    CheckedAddress a := by
  have choice : a = 58313 ∨ a = 58314 ∨ a = 58315 ∨ a = 58316 ∨ a = 58317 ∨ a = 58318 ∨ a = 58319 ∨ a = 58320 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target58313]
    exact ⟨move58313, price19157⟩
  · unfold CheckedAddress
    rw [target58314]
    exact ⟨move58314, price19158⟩
  · unfold CheckedAddress
    rw [target58315]
    exact ⟨move58315, price19146⟩
  · unfold CheckedAddress
    rw [target58316]
    exact ⟨move58316, price19150⟩
  · unfold CheckedAddress
    rw [target58317]
    exact ⟨move58317, price19150⟩
  · unfold CheckedAddress
    rw [target58318]
    exact ⟨move58318, price19154⟩
  · unfold CheckedAddress
    rw [target58319]
    exact ⟨move58319, price19154⟩
  · unfold CheckedAddress
    rw [target58320]
    exact ⟨move58320, price19149⟩

end Levine.RankThreeLowCharts.Chart290
