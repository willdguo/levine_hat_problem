import Levine.RankThreeLowCharts.Chart242SharedShards.Input
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices004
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

private theorem move49845 : moveTest 49845 = true := by kernel_check_true
private theorem target49845 : target (flat 49845) = 17089 := of_decide_eq_true (by kernel_check_true)

private theorem move49846 : moveTest 49846 = true := by kernel_check_true
private theorem target49846 : target (flat 49846) = 17097 := of_decide_eq_true (by kernel_check_true)

private theorem move49847 : moveTest 49847 = true := by kernel_check_true
private theorem target49847 : target (flat 49847) = 17087 := of_decide_eq_true (by kernel_check_true)

private theorem move49848 : moveTest 49848 = true := by kernel_check_true
private theorem target49848 : target (flat 49848) = 17087 := of_decide_eq_true (by kernel_check_true)

private theorem move49849 : moveTest 49849 = true := by kernel_check_true
private theorem target49849 : target (flat 49849) = 17087 := of_decide_eq_true (by kernel_check_true)

private theorem move49850 : moveTest 49850 = true := by kernel_check_true
private theorem target49850 : target (flat 49850) = 17094 := of_decide_eq_true (by kernel_check_true)

private theorem move49851 : moveTest 49851 = true := by kernel_check_true
private theorem target49851 : target (flat 49851) = 17092 := of_decide_eq_true (by kernel_check_true)

private theorem move49852 : moveTest 49852 = true := by kernel_check_true
private theorem target49852 : target (flat 49852) = 17098 := of_decide_eq_true (by kernel_check_true)

theorem moves20 (a : ℕ) (lo : 49845 ≤ a) (hi : a < 49853) :
    CheckedAddress a := by
  have choice : a = 49845 ∨ a = 49846 ∨ a = 49847 ∨ a = 49848 ∨ a = 49849 ∨ a = 49850 ∨ a = 49851 ∨ a = 49852 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target49845]
    exact ⟨move49845, price17089⟩
  · unfold CheckedAddress
    rw [target49846]
    exact ⟨move49846, price17097⟩
  · unfold CheckedAddress
    rw [target49847]
    exact ⟨move49847, price17087⟩
  · unfold CheckedAddress
    rw [target49848]
    exact ⟨move49848, price17087⟩
  · unfold CheckedAddress
    rw [target49849]
    exact ⟨move49849, price17087⟩
  · unfold CheckedAddress
    rw [target49850]
    exact ⟨move49850, price17094⟩
  · unfold CheckedAddress
    rw [target49851]
    exact ⟨move49851, price17092⟩
  · unfold CheckedAddress
    rw [target49852]
    exact ⟨move49852, price17098⟩

end Levine.RankThreeLowCharts.Chart242
