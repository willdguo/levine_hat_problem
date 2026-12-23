import Levine.RankThreeLowCharts.Chart1405SharedShards.Input
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices025

namespace Levine.RankThreeLowCharts.Chart1405
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move114123 : moveTest 114123 = true := by kernel_check_true
private theorem target114123 : target (flat 114123) = 49772 := of_decide_eq_true (by kernel_check_true)

private theorem move114124 : moveTest 114124 = true := by kernel_check_true
private theorem target114124 : target (flat 114124) = 49788 := of_decide_eq_true (by kernel_check_true)

private theorem move114125 : moveTest 114125 = true := by kernel_check_true
private theorem target114125 : target (flat 114125) = 49764 := of_decide_eq_true (by kernel_check_true)

private theorem move114126 : moveTest 114126 = true := by kernel_check_true
private theorem target114126 : target (flat 114126) = 49766 := of_decide_eq_true (by kernel_check_true)

private theorem move114127 : moveTest 114127 = true := by kernel_check_true
private theorem target114127 : target (flat 114127) = 49770 := of_decide_eq_true (by kernel_check_true)

private theorem move114128 : moveTest 114128 = true := by kernel_check_true
private theorem target114128 : target (flat 114128) = 49786 := of_decide_eq_true (by kernel_check_true)

private theorem move114129 : moveTest 114129 = true := by kernel_check_true
private theorem target114129 : target (flat 114129) = 49761 := of_decide_eq_true (by kernel_check_true)

private theorem move114130 : moveTest 114130 = true := by kernel_check_true
private theorem target114130 : target (flat 114130) = 49803 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 114123 ≤ a) (hi : a < 114131) :
    CheckedAddress a := by
  have choice : a = 114123 ∨ a = 114124 ∨ a = 114125 ∨ a = 114126 ∨ a = 114127 ∨ a = 114128 ∨ a = 114129 ∨ a = 114130 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target114123]
    exact ⟨move114123, price49772⟩
  · unfold CheckedAddress
    rw [target114124]
    exact ⟨move114124, price49788⟩
  · unfold CheckedAddress
    rw [target114125]
    exact ⟨move114125, price49764⟩
  · unfold CheckedAddress
    rw [target114126]
    exact ⟨move114126, price49766⟩
  · unfold CheckedAddress
    rw [target114127]
    exact ⟨move114127, price49770⟩
  · unfold CheckedAddress
    rw [target114128]
    exact ⟨move114128, price49786⟩
  · unfold CheckedAddress
    rw [target114129]
    exact ⟨move114129, price49761⟩
  · unfold CheckedAddress
    rw [target114130]
    exact ⟨move114130, price49803⟩

end Levine.RankThreeLowCharts.Chart1405
