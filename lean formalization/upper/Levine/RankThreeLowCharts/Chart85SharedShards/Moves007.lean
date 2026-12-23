import Levine.RankThreeLowCharts.Chart85SharedShards.Input
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart85
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move30903 : moveTest 30903 = true := by kernel_check_true
private theorem target30903 : target (flat 30903) = 9303 := of_decide_eq_true (by kernel_check_true)

private theorem move30904 : moveTest 30904 = true := by kernel_check_true
private theorem target30904 : target (flat 30904) = 9302 := of_decide_eq_true (by kernel_check_true)

private theorem move30905 : moveTest 30905 = true := by kernel_check_true
private theorem target30905 : target (flat 30905) = 9312 := of_decide_eq_true (by kernel_check_true)

private theorem move30906 : moveTest 30906 = true := by kernel_check_true
private theorem target30906 : target (flat 30906) = 9326 := of_decide_eq_true (by kernel_check_true)

private theorem move30907 : moveTest 30907 = true := by kernel_check_true
private theorem target30907 : target (flat 30907) = 9311 := of_decide_eq_true (by kernel_check_true)

private theorem move30908 : moveTest 30908 = true := by kernel_check_true
private theorem target30908 : target (flat 30908) = 9322 := of_decide_eq_true (by kernel_check_true)

private theorem move30909 : moveTest 30909 = true := by kernel_check_true
private theorem target30909 : target (flat 30909) = 9306 := of_decide_eq_true (by kernel_check_true)

private theorem move30910 : moveTest 30910 = true := by kernel_check_true
private theorem target30910 : target (flat 30910) = 9320 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 30903 ≤ a) (hi : a < 30911) :
    CheckedAddress a := by
  have choice : a = 30903 ∨ a = 30904 ∨ a = 30905 ∨ a = 30906 ∨ a = 30907 ∨ a = 30908 ∨ a = 30909 ∨ a = 30910 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target30903]
    exact ⟨move30903, price9303⟩
  · unfold CheckedAddress
    rw [target30904]
    exact ⟨move30904, price9302⟩
  · unfold CheckedAddress
    rw [target30905]
    exact ⟨move30905, price9312⟩
  · unfold CheckedAddress
    rw [target30906]
    exact ⟨move30906, price9326⟩
  · unfold CheckedAddress
    rw [target30907]
    exact ⟨move30907, price9311⟩
  · unfold CheckedAddress
    rw [target30908]
    exact ⟨move30908, price9322⟩
  · unfold CheckedAddress
    rw [target30909]
    exact ⟨move30909, price9306⟩
  · unfold CheckedAddress
    rw [target30910]
    exact ⟨move30910, price9320⟩

end Levine.RankThreeLowCharts.Chart85
