import Levine.RankThreeLowCharts.Chart290SharedShards.Input
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart290
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move58209 : moveTest 58209 = true := by kernel_check_true
private theorem target58209 : target (flat 58209) = 19147 := of_decide_eq_true (by kernel_check_true)

private theorem move58210 : moveTest 58210 = true := by kernel_check_true
private theorem target58210 : target (flat 58210) = 19151 := of_decide_eq_true (by kernel_check_true)

private theorem move58211 : moveTest 58211 = true := by kernel_check_true
private theorem target58211 : target (flat 58211) = 19151 := of_decide_eq_true (by kernel_check_true)

private theorem move58212 : moveTest 58212 = true := by kernel_check_true
private theorem target58212 : target (flat 58212) = 19151 := of_decide_eq_true (by kernel_check_true)

private theorem move58213 : moveTest 58213 = true := by kernel_check_true
private theorem target58213 : target (flat 58213) = 19151 := of_decide_eq_true (by kernel_check_true)

private theorem move58214 : moveTest 58214 = true := by kernel_check_true
private theorem target58214 : target (flat 58214) = 19165 := of_decide_eq_true (by kernel_check_true)

private theorem move58215 : moveTest 58215 = true := by kernel_check_true
private theorem target58215 : target (flat 58215) = 19149 := of_decide_eq_true (by kernel_check_true)

private theorem move58216 : moveTest 58216 = true := by kernel_check_true
private theorem target58216 : target (flat 58216) = 19146 := of_decide_eq_true (by kernel_check_true)


theorem moves0 (a : ℕ) (lo : 58209 ≤ a) (hi : a < 58217) :
    CheckedAddress a := by
  have choice : a = 58209 ∨ a = 58210 ∨ a = 58211 ∨ a = 58212 ∨ a = 58213 ∨ a = 58214 ∨ a = 58215 ∨ a = 58216 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target58209]
    exact ⟨move58209, price19147⟩
  · unfold CheckedAddress
    rw [target58210]
    exact ⟨move58210, price19151⟩
  · unfold CheckedAddress
    rw [target58211]
    exact ⟨move58211, price19151⟩
  · unfold CheckedAddress
    rw [target58212]
    exact ⟨move58212, price19151⟩
  · unfold CheckedAddress
    rw [target58213]
    exact ⟨move58213, price19151⟩
  · unfold CheckedAddress
    rw [target58214]
    exact ⟨move58214, price19165⟩
  · unfold CheckedAddress
    rw [target58215]
    exact ⟨move58215, price19149⟩
  · unfold CheckedAddress
    rw [target58216]
    exact ⟨move58216, price19146⟩

end Levine.RankThreeLowCharts.Chart290
