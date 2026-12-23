import Levine.RankThreeLowCharts.Chart219SharedShards.Input
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart219
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move45441 : moveTest 45441 = true := by kernel_check_true
private theorem target45441 : target (flat 45441) = 16634 := of_decide_eq_true (by kernel_check_true)

private theorem move45442 : moveTest 45442 = true := by kernel_check_true
private theorem target45442 : target (flat 45442) = 16635 := of_decide_eq_true (by kernel_check_true)

private theorem move45443 : moveTest 45443 = true := by kernel_check_true
private theorem target45443 : target (flat 45443) = 16633 := of_decide_eq_true (by kernel_check_true)

private theorem move45444 : moveTest 45444 = true := by kernel_check_true
private theorem target45444 : target (flat 45444) = 16633 := of_decide_eq_true (by kernel_check_true)

private theorem move45445 : moveTest 45445 = true := by kernel_check_true
private theorem target45445 : target (flat 45445) = 16623 := of_decide_eq_true (by kernel_check_true)

private theorem move45446 : moveTest 45446 = true := by kernel_check_true
private theorem target45446 : target (flat 45446) = 16624 := of_decide_eq_true (by kernel_check_true)

private theorem move45447 : moveTest 45447 = true := by kernel_check_true
private theorem target45447 : target (flat 45447) = 16641 := of_decide_eq_true (by kernel_check_true)

private theorem move45448 : moveTest 45448 = true := by kernel_check_true
private theorem target45448 : target (flat 45448) = 16641 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 45441 ≤ a) (hi : a < 45449) :
    CheckedAddress a := by
  have choice : a = 45441 ∨ a = 45442 ∨ a = 45443 ∨ a = 45444 ∨ a = 45445 ∨ a = 45446 ∨ a = 45447 ∨ a = 45448 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target45441]
    exact ⟨move45441, price16634⟩
  · unfold CheckedAddress
    rw [target45442]
    exact ⟨move45442, price16635⟩
  · unfold CheckedAddress
    rw [target45443]
    exact ⟨move45443, price16633⟩
  · unfold CheckedAddress
    rw [target45444]
    exact ⟨move45444, price16633⟩
  · unfold CheckedAddress
    rw [target45445]
    exact ⟨move45445, price16623⟩
  · unfold CheckedAddress
    rw [target45446]
    exact ⟨move45446, price16624⟩
  · unfold CheckedAddress
    rw [target45447]
    exact ⟨move45447, price16641⟩
  · unfold CheckedAddress
    rw [target45448]
    exact ⟨move45448, price16641⟩

end Levine.RankThreeLowCharts.Chart219
