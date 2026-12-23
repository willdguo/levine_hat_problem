import Levine.RankThreeLowCharts.Chart242SharedShards.Input
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart242
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move49877 : moveTest 49877 = true := by kernel_check_true
private theorem target49877 : target (flat 49877) = 17098 := of_decide_eq_true (by kernel_check_true)

private theorem move49878 : moveTest 49878 = true := by kernel_check_true
private theorem target49878 : target (flat 49878) = 17099 := of_decide_eq_true (by kernel_check_true)

private theorem move49879 : moveTest 49879 = true := by kernel_check_true
private theorem target49879 : target (flat 49879) = 17102 := of_decide_eq_true (by kernel_check_true)

private theorem move49880 : moveTest 49880 = true := by kernel_check_true
private theorem target49880 : target (flat 49880) = 17098 := of_decide_eq_true (by kernel_check_true)

private theorem move49881 : moveTest 49881 = true := by kernel_check_true
private theorem target49881 : target (flat 49881) = 17099 := of_decide_eq_true (by kernel_check_true)

private theorem move49882 : moveTest 49882 = true := by kernel_check_true
private theorem target49882 : target (flat 49882) = 17102 := of_decide_eq_true (by kernel_check_true)

private theorem move49883 : moveTest 49883 = true := by kernel_check_true
private theorem target49883 : target (flat 49883) = 17101 := of_decide_eq_true (by kernel_check_true)

private theorem move49884 : moveTest 49884 = true := by kernel_check_true
private theorem target49884 : target (flat 49884) = 17096 := of_decide_eq_true (by kernel_check_true)

theorem moves24 (a : ℕ) (lo : 49877 ≤ a) (hi : a < 49885) :
    CheckedAddress a := by
  have choice : a = 49877 ∨ a = 49878 ∨ a = 49879 ∨ a = 49880 ∨ a = 49881 ∨ a = 49882 ∨ a = 49883 ∨ a = 49884 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target49877]
    exact ⟨move49877, price17098⟩
  · unfold CheckedAddress
    rw [target49878]
    exact ⟨move49878, price17099⟩
  · unfold CheckedAddress
    rw [target49879]
    exact ⟨move49879, price17102⟩
  · unfold CheckedAddress
    rw [target49880]
    exact ⟨move49880, price17098⟩
  · unfold CheckedAddress
    rw [target49881]
    exact ⟨move49881, price17099⟩
  · unfold CheckedAddress
    rw [target49882]
    exact ⟨move49882, price17102⟩
  · unfold CheckedAddress
    rw [target49883]
    exact ⟨move49883, price17101⟩
  · unfold CheckedAddress
    rw [target49884]
    exact ⟨move49884, price17096⟩

end Levine.RankThreeLowCharts.Chart242
