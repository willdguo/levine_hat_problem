import Levine.RankThreeLowCharts.Chart41SharedShards.Input
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart41
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move18987 : moveTest 18987 = true := by kernel_check_true
private theorem target18987 : target (flat 18987) = 3252 := of_decide_eq_true (by kernel_check_true)

private theorem move18988 : moveTest 18988 = true := by kernel_check_true
private theorem target18988 : target (flat 18988) = 3257 := of_decide_eq_true (by kernel_check_true)

private theorem move18989 : moveTest 18989 = true := by kernel_check_true
private theorem target18989 : target (flat 18989) = 3257 := of_decide_eq_true (by kernel_check_true)

private theorem move18990 : moveTest 18990 = true := by kernel_check_true
private theorem target18990 : target (flat 18990) = 3264 := of_decide_eq_true (by kernel_check_true)

private theorem move18991 : moveTest 18991 = true := by kernel_check_true
private theorem target18991 : target (flat 18991) = 3267 := of_decide_eq_true (by kernel_check_true)

private theorem move18992 : moveTest 18992 = true := by kernel_check_true
private theorem target18992 : target (flat 18992) = 3261 := of_decide_eq_true (by kernel_check_true)

private theorem move18993 : moveTest 18993 = true := by kernel_check_true
private theorem target18993 : target (flat 18993) = 3273 := of_decide_eq_true (by kernel_check_true)

private theorem move18994 : moveTest 18994 = true := by kernel_check_true
private theorem target18994 : target (flat 18994) = 3267 := of_decide_eq_true (by kernel_check_true)


theorem moves15 (a : ℕ) (lo : 18987 ≤ a) (hi : a < 18995) :
    CheckedAddress a := by
  have choice : a = 18987 ∨ a = 18988 ∨ a = 18989 ∨ a = 18990 ∨ a = 18991 ∨ a = 18992 ∨ a = 18993 ∨ a = 18994 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target18987]
    exact ⟨move18987, price3252⟩
  · unfold CheckedAddress
    rw [target18988]
    exact ⟨move18988, price3257⟩
  · unfold CheckedAddress
    rw [target18989]
    exact ⟨move18989, price3257⟩
  · unfold CheckedAddress
    rw [target18990]
    exact ⟨move18990, price3264⟩
  · unfold CheckedAddress
    rw [target18991]
    exact ⟨move18991, price3267⟩
  · unfold CheckedAddress
    rw [target18992]
    exact ⟨move18992, price3261⟩
  · unfold CheckedAddress
    rw [target18993]
    exact ⟨move18993, price3273⟩
  · unfold CheckedAddress
    rw [target18994]
    exact ⟨move18994, price3267⟩

end Levine.RankThreeLowCharts.Chart41
