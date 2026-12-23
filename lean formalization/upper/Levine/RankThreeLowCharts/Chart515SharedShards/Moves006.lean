import Levine.RankThreeLowCharts.Chart515SharedShards.Input
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart515
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80866 : moveTest 80866 = true := by kernel_check_true
private theorem target80866 : target (flat 80866) = 30916 := of_decide_eq_true (by kernel_check_true)

private theorem move80867 : moveTest 80867 = true := by kernel_check_true
private theorem target80867 : target (flat 80867) = 30932 := of_decide_eq_true (by kernel_check_true)

private theorem move80868 : moveTest 80868 = true := by kernel_check_true
private theorem target80868 : target (flat 80868) = 30921 := of_decide_eq_true (by kernel_check_true)

private theorem move80869 : moveTest 80869 = true := by kernel_check_true
private theorem target80869 : target (flat 80869) = 30931 := of_decide_eq_true (by kernel_check_true)

private theorem move80870 : moveTest 80870 = true := by kernel_check_true
private theorem target80870 : target (flat 80870) = 30929 := of_decide_eq_true (by kernel_check_true)

private theorem move80871 : moveTest 80871 = true := by kernel_check_true
private theorem target80871 : target (flat 80871) = 30894 := of_decide_eq_true (by kernel_check_true)

private theorem move80872 : moveTest 80872 = true := by kernel_check_true
private theorem target80872 : target (flat 80872) = 30922 := of_decide_eq_true (by kernel_check_true)

private theorem move80873 : moveTest 80873 = true := by kernel_check_true
private theorem target80873 : target (flat 80873) = 30894 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 80866 ≤ a) (hi : a < 80874) :
    CheckedAddress a := by
  have choice : a = 80866 ∨ a = 80867 ∨ a = 80868 ∨ a = 80869 ∨ a = 80870 ∨ a = 80871 ∨ a = 80872 ∨ a = 80873 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80866]
    exact ⟨move80866, price30916⟩
  · unfold CheckedAddress
    rw [target80867]
    exact ⟨move80867, price30932⟩
  · unfold CheckedAddress
    rw [target80868]
    exact ⟨move80868, price30921⟩
  · unfold CheckedAddress
    rw [target80869]
    exact ⟨move80869, price30931⟩
  · unfold CheckedAddress
    rw [target80870]
    exact ⟨move80870, price30929⟩
  · unfold CheckedAddress
    rw [target80871]
    exact ⟨move80871, price30894⟩
  · unfold CheckedAddress
    rw [target80872]
    exact ⟨move80872, price30922⟩
  · unfold CheckedAddress
    rw [target80873]
    exact ⟨move80873, price30894⟩

end Levine.RankThreeLowCharts.Chart515
