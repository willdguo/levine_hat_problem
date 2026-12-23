import Levine.RankThreeLowCharts.Chart242SharedShards.Input
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart242
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move49861 : moveTest 49861 = true := by kernel_check_true
private theorem target49861 : target (flat 49861) = 17096 := of_decide_eq_true (by kernel_check_true)

private theorem move49862 : moveTest 49862 = true := by kernel_check_true
private theorem target49862 : target (flat 49862) = 17096 := of_decide_eq_true (by kernel_check_true)

private theorem move49863 : moveTest 49863 = true := by kernel_check_true
private theorem target49863 : target (flat 49863) = 17098 := of_decide_eq_true (by kernel_check_true)

private theorem move49864 : moveTest 49864 = true := by kernel_check_true
private theorem target49864 : target (flat 49864) = 17092 := of_decide_eq_true (by kernel_check_true)

private theorem move49865 : moveTest 49865 = true := by kernel_check_true
private theorem target49865 : target (flat 49865) = 17098 := of_decide_eq_true (by kernel_check_true)

private theorem move49866 : moveTest 49866 = true := by kernel_check_true
private theorem target49866 : target (flat 49866) = 17094 := of_decide_eq_true (by kernel_check_true)

private theorem move49867 : moveTest 49867 = true := by kernel_check_true
private theorem target49867 : target (flat 49867) = 17098 := of_decide_eq_true (by kernel_check_true)

private theorem move49868 : moveTest 49868 = true := by kernel_check_true
private theorem target49868 : target (flat 49868) = 17092 := of_decide_eq_true (by kernel_check_true)

theorem moves22 (a : ℕ) (lo : 49861 ≤ a) (hi : a < 49869) :
    CheckedAddress a := by
  have choice : a = 49861 ∨ a = 49862 ∨ a = 49863 ∨ a = 49864 ∨ a = 49865 ∨ a = 49866 ∨ a = 49867 ∨ a = 49868 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target49861]
    exact ⟨move49861, price17096⟩
  · unfold CheckedAddress
    rw [target49862]
    exact ⟨move49862, price17096⟩
  · unfold CheckedAddress
    rw [target49863]
    exact ⟨move49863, price17098⟩
  · unfold CheckedAddress
    rw [target49864]
    exact ⟨move49864, price17092⟩
  · unfold CheckedAddress
    rw [target49865]
    exact ⟨move49865, price17098⟩
  · unfold CheckedAddress
    rw [target49866]
    exact ⟨move49866, price17094⟩
  · unfold CheckedAddress
    rw [target49867]
    exact ⟨move49867, price17098⟩
  · unfold CheckedAddress
    rw [target49868]
    exact ⟨move49868, price17092⟩

end Levine.RankThreeLowCharts.Chart242
