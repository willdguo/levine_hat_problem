import Levine.RankThreeLowCharts.Chart278SharedShards.Input
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart278
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move56863 : moveTest 56863 = true := by kernel_check_true
private theorem target56863 : target (flat 56863) = 18827 := of_decide_eq_true (by kernel_check_true)

private theorem move56864 : moveTest 56864 = true := by kernel_check_true
private theorem target56864 : target (flat 56864) = 18841 := of_decide_eq_true (by kernel_check_true)

private theorem move56865 : moveTest 56865 = true := by kernel_check_true
private theorem target56865 : target (flat 56865) = 18840 := of_decide_eq_true (by kernel_check_true)

private theorem move56866 : moveTest 56866 = true := by kernel_check_true
private theorem target56866 : target (flat 56866) = 18848 := of_decide_eq_true (by kernel_check_true)

private theorem move56867 : moveTest 56867 = true := by kernel_check_true
private theorem target56867 : target (flat 56867) = 18829 := of_decide_eq_true (by kernel_check_true)

private theorem move56868 : moveTest 56868 = true := by kernel_check_true
private theorem target56868 : target (flat 56868) = 18844 := of_decide_eq_true (by kernel_check_true)

private theorem move56869 : moveTest 56869 = true := by kernel_check_true
private theorem target56869 : target (flat 56869) = 18843 := of_decide_eq_true (by kernel_check_true)

private theorem move56870 : moveTest 56870 = true := by kernel_check_true
private theorem target56870 : target (flat 56870) = 18826 := of_decide_eq_true (by kernel_check_true)


theorem moves12 (a : ℕ) (lo : 56863 ≤ a) (hi : a < 56871) :
    CheckedAddress a := by
  have choice : a = 56863 ∨ a = 56864 ∨ a = 56865 ∨ a = 56866 ∨ a = 56867 ∨ a = 56868 ∨ a = 56869 ∨ a = 56870 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target56863]
    exact ⟨move56863, price18827⟩
  · unfold CheckedAddress
    rw [target56864]
    exact ⟨move56864, price18841⟩
  · unfold CheckedAddress
    rw [target56865]
    exact ⟨move56865, price18840⟩
  · unfold CheckedAddress
    rw [target56866]
    exact ⟨move56866, price18848⟩
  · unfold CheckedAddress
    rw [target56867]
    exact ⟨move56867, price18829⟩
  · unfold CheckedAddress
    rw [target56868]
    exact ⟨move56868, price18844⟩
  · unfold CheckedAddress
    rw [target56869]
    exact ⟨move56869, price18843⟩
  · unfold CheckedAddress
    rw [target56870]
    exact ⟨move56870, price18826⟩

end Levine.RankThreeLowCharts.Chart278
