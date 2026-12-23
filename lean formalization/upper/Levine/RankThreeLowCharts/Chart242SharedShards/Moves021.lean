import Levine.RankThreeLowCharts.Chart242SharedShards.Input
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices003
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

private theorem move49853 : moveTest 49853 = true := by kernel_check_true
private theorem target49853 : target (flat 49853) = 17098 := of_decide_eq_true (by kernel_check_true)

private theorem move49854 : moveTest 49854 = true := by kernel_check_true
private theorem target49854 : target (flat 49854) = 17087 := of_decide_eq_true (by kernel_check_true)

private theorem move49855 : moveTest 49855 = true := by kernel_check_true
private theorem target49855 : target (flat 49855) = 17092 := of_decide_eq_true (by kernel_check_true)

private theorem move49856 : moveTest 49856 = true := by kernel_check_true
private theorem target49856 : target (flat 49856) = 17098 := of_decide_eq_true (by kernel_check_true)

private theorem move49857 : moveTest 49857 = true := by kernel_check_true
private theorem target49857 : target (flat 49857) = 17098 := of_decide_eq_true (by kernel_check_true)

private theorem move49858 : moveTest 49858 = true := by kernel_check_true
private theorem target49858 : target (flat 49858) = 17094 := of_decide_eq_true (by kernel_check_true)

private theorem move49859 : moveTest 49859 = true := by kernel_check_true
private theorem target49859 : target (flat 49859) = 17096 := of_decide_eq_true (by kernel_check_true)

private theorem move49860 : moveTest 49860 = true := by kernel_check_true
private theorem target49860 : target (flat 49860) = 17094 := of_decide_eq_true (by kernel_check_true)

theorem moves21 (a : ℕ) (lo : 49853 ≤ a) (hi : a < 49861) :
    CheckedAddress a := by
  have choice : a = 49853 ∨ a = 49854 ∨ a = 49855 ∨ a = 49856 ∨ a = 49857 ∨ a = 49858 ∨ a = 49859 ∨ a = 49860 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target49853]
    exact ⟨move49853, price17098⟩
  · unfold CheckedAddress
    rw [target49854]
    exact ⟨move49854, price17087⟩
  · unfold CheckedAddress
    rw [target49855]
    exact ⟨move49855, price17092⟩
  · unfold CheckedAddress
    rw [target49856]
    exact ⟨move49856, price17098⟩
  · unfold CheckedAddress
    rw [target49857]
    exact ⟨move49857, price17098⟩
  · unfold CheckedAddress
    rw [target49858]
    exact ⟨move49858, price17094⟩
  · unfold CheckedAddress
    rw [target49859]
    exact ⟨move49859, price17096⟩
  · unfold CheckedAddress
    rw [target49860]
    exact ⟨move49860, price17094⟩

end Levine.RankThreeLowCharts.Chart242
