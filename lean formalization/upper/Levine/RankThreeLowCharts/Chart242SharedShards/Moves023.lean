import Levine.RankThreeLowCharts.Chart242SharedShards.Input
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart242
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move49869 : moveTest 49869 = true := by kernel_check_true
private theorem target49869 : target (flat 49869) = 17098 := of_decide_eq_true (by kernel_check_true)

private theorem move49870 : moveTest 49870 = true := by kernel_check_true
private theorem target49870 : target (flat 49870) = 17087 := of_decide_eq_true (by kernel_check_true)

private theorem move49871 : moveTest 49871 = true := by kernel_check_true
private theorem target49871 : target (flat 49871) = 17094 := of_decide_eq_true (by kernel_check_true)

private theorem move49872 : moveTest 49872 = true := by kernel_check_true
private theorem target49872 : target (flat 49872) = 17100 := of_decide_eq_true (by kernel_check_true)

private theorem move49873 : moveTest 49873 = true := by kernel_check_true
private theorem target49873 : target (flat 49873) = 17094 := of_decide_eq_true (by kernel_check_true)

private theorem move49874 : moveTest 49874 = true := by kernel_check_true
private theorem target49874 : target (flat 49874) = 17100 := of_decide_eq_true (by kernel_check_true)

private theorem move49875 : moveTest 49875 = true := by kernel_check_true
private theorem target49875 : target (flat 49875) = 17087 := of_decide_eq_true (by kernel_check_true)

private theorem move49876 : moveTest 49876 = true := by kernel_check_true
private theorem target49876 : target (flat 49876) = 17101 := of_decide_eq_true (by kernel_check_true)

theorem moves23 (a : ℕ) (lo : 49869 ≤ a) (hi : a < 49877) :
    CheckedAddress a := by
  have choice : a = 49869 ∨ a = 49870 ∨ a = 49871 ∨ a = 49872 ∨ a = 49873 ∨ a = 49874 ∨ a = 49875 ∨ a = 49876 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target49869]
    exact ⟨move49869, price17098⟩
  · unfold CheckedAddress
    rw [target49870]
    exact ⟨move49870, price17087⟩
  · unfold CheckedAddress
    rw [target49871]
    exact ⟨move49871, price17094⟩
  · unfold CheckedAddress
    rw [target49872]
    exact ⟨move49872, price17100⟩
  · unfold CheckedAddress
    rw [target49873]
    exact ⟨move49873, price17094⟩
  · unfold CheckedAddress
    rw [target49874]
    exact ⟨move49874, price17100⟩
  · unfold CheckedAddress
    rw [target49875]
    exact ⟨move49875, price17087⟩
  · unfold CheckedAddress
    rw [target49876]
    exact ⟨move49876, price17101⟩

end Levine.RankThreeLowCharts.Chart242
