import Levine.RankThreeLowCharts.Chart1520SharedShards.Input
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices003

namespace Levine.RankThreeLowCharts.Chart1520
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move116007 : moveTest 116007 = true := by kernel_check_true
private theorem target116007 : target (flat 116007) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move116008 : moveTest 116008 = true := by kernel_check_true
private theorem target116008 : target (flat 116008) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move116009 : moveTest 116009 = true := by kernel_check_true
private theorem target116009 : target (flat 116009) = 50485 := of_decide_eq_true (by kernel_check_true)

private theorem move116010 : moveTest 116010 = true := by kernel_check_true
private theorem target116010 : target (flat 116010) = 50485 := of_decide_eq_true (by kernel_check_true)

private theorem move116011 : moveTest 116011 = true := by kernel_check_true
private theorem target116011 : target (flat 116011) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move116012 : moveTest 116012 = true := by kernel_check_true
private theorem target116012 : target (flat 116012) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move116013 : moveTest 116013 = true := by kernel_check_true
private theorem target116013 : target (flat 116013) = 50488 := of_decide_eq_true (by kernel_check_true)

private theorem move116014 : moveTest 116014 = true := by kernel_check_true
private theorem target116014 : target (flat 116014) = 50488 := of_decide_eq_true (by kernel_check_true)


theorem moves18 (a : ℕ) (lo : 116007 ≤ a) (hi : a < 116015) :
    CheckedAddress a := by
  have choice : a = 116007 ∨ a = 116008 ∨ a = 116009 ∨ a = 116010 ∨ a = 116011 ∨ a = 116012 ∨ a = 116013 ∨ a = 116014 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target116007]
    exact ⟨move116007, price50487⟩
  · unfold CheckedAddress
    rw [target116008]
    exact ⟨move116008, price50487⟩
  · unfold CheckedAddress
    rw [target116009]
    exact ⟨move116009, price50485⟩
  · unfold CheckedAddress
    rw [target116010]
    exact ⟨move116010, price50485⟩
  · unfold CheckedAddress
    rw [target116011]
    exact ⟨move116011, price50487⟩
  · unfold CheckedAddress
    rw [target116012]
    exact ⟨move116012, price50487⟩
  · unfold CheckedAddress
    rw [target116013]
    exact ⟨move116013, price50488⟩
  · unfold CheckedAddress
    rw [target116014]
    exact ⟨move116014, price50488⟩

end Levine.RankThreeLowCharts.Chart1520
