import Levine.RankThreeLowCharts.Chart242SharedShards.Input
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices006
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

private theorem move49893 : moveTest 49893 = true := by kernel_check_true
private theorem target49893 : target (flat 49893) = 17101 := of_decide_eq_true (by kernel_check_true)

private theorem move49894 : moveTest 49894 = true := by kernel_check_true
private theorem target49894 : target (flat 49894) = 17092 := of_decide_eq_true (by kernel_check_true)

private theorem move49895 : moveTest 49895 = true := by kernel_check_true
private theorem target49895 : target (flat 49895) = 17103 := of_decide_eq_true (by kernel_check_true)

private theorem move49896 : moveTest 49896 = true := by kernel_check_true
private theorem target49896 : target (flat 49896) = 17099 := of_decide_eq_true (by kernel_check_true)

private theorem move49897 : moveTest 49897 = true := by kernel_check_true
private theorem target49897 : target (flat 49897) = 17096 := of_decide_eq_true (by kernel_check_true)

private theorem move49898 : moveTest 49898 = true := by kernel_check_true
private theorem target49898 : target (flat 49898) = 17101 := of_decide_eq_true (by kernel_check_true)

private theorem move49899 : moveTest 49899 = true := by kernel_check_true
private theorem target49899 : target (flat 49899) = 17100 := of_decide_eq_true (by kernel_check_true)

private theorem move49900 : moveTest 49900 = true := by kernel_check_true
private theorem target49900 : target (flat 49900) = 17100 := of_decide_eq_true (by kernel_check_true)

theorem moves26 (a : ℕ) (lo : 49893 ≤ a) (hi : a < 49901) :
    CheckedAddress a := by
  have choice : a = 49893 ∨ a = 49894 ∨ a = 49895 ∨ a = 49896 ∨ a = 49897 ∨ a = 49898 ∨ a = 49899 ∨ a = 49900 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target49893]
    exact ⟨move49893, price17101⟩
  · unfold CheckedAddress
    rw [target49894]
    exact ⟨move49894, price17092⟩
  · unfold CheckedAddress
    rw [target49895]
    exact ⟨move49895, price17103⟩
  · unfold CheckedAddress
    rw [target49896]
    exact ⟨move49896, price17099⟩
  · unfold CheckedAddress
    rw [target49897]
    exact ⟨move49897, price17096⟩
  · unfold CheckedAddress
    rw [target49898]
    exact ⟨move49898, price17101⟩
  · unfold CheckedAddress
    rw [target49899]
    exact ⟨move49899, price17100⟩
  · unfold CheckedAddress
    rw [target49900]
    exact ⟨move49900, price17100⟩

end Levine.RankThreeLowCharts.Chart242
