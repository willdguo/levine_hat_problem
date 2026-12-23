import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106863 : moveTest 106863 = true := by kernel_check_true
private theorem target106863 : target (flat 106863) = 45337 := of_decide_eq_true (by kernel_check_true)

private theorem move106864 : moveTest 106864 = true := by kernel_check_true
private theorem target106864 : target (flat 106864) = 45330 := of_decide_eq_true (by kernel_check_true)

private theorem move106865 : moveTest 106865 = true := by kernel_check_true
private theorem target106865 : target (flat 106865) = 45332 := of_decide_eq_true (by kernel_check_true)

private theorem move106866 : moveTest 106866 = true := by kernel_check_true
private theorem target106866 : target (flat 106866) = 45356 := of_decide_eq_true (by kernel_check_true)

private theorem move106867 : moveTest 106867 = true := by kernel_check_true
private theorem target106867 : target (flat 106867) = 45333 := of_decide_eq_true (by kernel_check_true)

private theorem move106868 : moveTest 106868 = true := by kernel_check_true
private theorem target106868 : target (flat 106868) = 45331 := of_decide_eq_true (by kernel_check_true)

private theorem move106869 : moveTest 106869 = true := by kernel_check_true
private theorem target106869 : target (flat 106869) = 45343 := of_decide_eq_true (by kernel_check_true)

private theorem move106870 : moveTest 106870 = true := by kernel_check_true
private theorem target106870 : target (flat 106870) = 45347 := of_decide_eq_true (by kernel_check_true)

theorem moves32 (a : ℕ) (lo : 106863 ≤ a) (hi : a < 106871) :
    CheckedAddress a := by
  have choice : a = 106863 ∨ a = 106864 ∨ a = 106865 ∨ a = 106866 ∨ a = 106867 ∨ a = 106868 ∨ a = 106869 ∨ a = 106870 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106863]
    exact ⟨move106863, price45337⟩
  · unfold CheckedAddress
    rw [target106864]
    exact ⟨move106864, price45330⟩
  · unfold CheckedAddress
    rw [target106865]
    exact ⟨move106865, price45332⟩
  · unfold CheckedAddress
    rw [target106866]
    exact ⟨move106866, price45356⟩
  · unfold CheckedAddress
    rw [target106867]
    exact ⟨move106867, price45333⟩
  · unfold CheckedAddress
    rw [target106868]
    exact ⟨move106868, price45331⟩
  · unfold CheckedAddress
    rw [target106869]
    exact ⟨move106869, price45343⟩
  · unfold CheckedAddress
    rw [target106870]
    exact ⟨move106870, price45347⟩

end Levine.RankThreeLowCharts.Chart1037
