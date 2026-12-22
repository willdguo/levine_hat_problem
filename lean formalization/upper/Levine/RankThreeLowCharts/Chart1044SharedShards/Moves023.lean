import Levine.RankThreeLowCharts.Chart1044SharedShards.Input
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices003

namespace Levine.RankThreeLowCharts.Chart1044
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107435 : moveTest 107435 = true := by kernel_check_true
private theorem target107435 : target (flat 107435) = 45384 := of_decide_eq_true (by kernel_check_true)

private theorem move107436 : moveTest 107436 = true := by kernel_check_true
private theorem target107436 : target (flat 107436) = 45384 := of_decide_eq_true (by kernel_check_true)

private theorem move107437 : moveTest 107437 = true := by kernel_check_true
private theorem target107437 : target (flat 107437) = 45380 := of_decide_eq_true (by kernel_check_true)

private theorem move107438 : moveTest 107438 = true := by kernel_check_true
private theorem target107438 : target (flat 107438) = 45384 := of_decide_eq_true (by kernel_check_true)

private theorem move107439 : moveTest 107439 = true := by kernel_check_true
private theorem target107439 : target (flat 107439) = 45384 := of_decide_eq_true (by kernel_check_true)

private theorem move107440 : moveTest 107440 = true := by kernel_check_true
private theorem target107440 : target (flat 107440) = 45382 := of_decide_eq_true (by kernel_check_true)

private theorem move107441 : moveTest 107441 = true := by kernel_check_true
private theorem target107441 : target (flat 107441) = 45386 := of_decide_eq_true (by kernel_check_true)

private theorem move107442 : moveTest 107442 = true := by kernel_check_true
private theorem target107442 : target (flat 107442) = 45383 := of_decide_eq_true (by kernel_check_true)


theorem moves23 (a : ℕ) (lo : 107435 ≤ a) (hi : a < 107443) :
    CheckedAddress a := by
  have choice : a = 107435 ∨ a = 107436 ∨ a = 107437 ∨ a = 107438 ∨ a = 107439 ∨ a = 107440 ∨ a = 107441 ∨ a = 107442 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107435]
    exact ⟨move107435, price45384⟩
  · unfold CheckedAddress
    rw [target107436]
    exact ⟨move107436, price45384⟩
  · unfold CheckedAddress
    rw [target107437]
    exact ⟨move107437, price45380⟩
  · unfold CheckedAddress
    rw [target107438]
    exact ⟨move107438, price45384⟩
  · unfold CheckedAddress
    rw [target107439]
    exact ⟨move107439, price45384⟩
  · unfold CheckedAddress
    rw [target107440]
    exact ⟨move107440, price45382⟩
  · unfold CheckedAddress
    rw [target107441]
    exact ⟨move107441, price45386⟩
  · unfold CheckedAddress
    rw [target107442]
    exact ⟨move107442, price45383⟩

end Levine.RankThreeLowCharts.Chart1044
