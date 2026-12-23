import Levine.RankThreeLowCharts.Chart242SharedShards.Input
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart242
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move49901 : moveTest 49901 = true := by kernel_check_true
private theorem target49901 : target (flat 49901) = 17098 := of_decide_eq_true (by kernel_check_true)

private theorem move49902 : moveTest 49902 = true := by kernel_check_true
private theorem target49902 : target (flat 49902) = 17102 := of_decide_eq_true (by kernel_check_true)

private theorem move49903 : moveTest 49903 = true := by kernel_check_true
private theorem target49903 : target (flat 49903) = 17099 := of_decide_eq_true (by kernel_check_true)

private theorem move49904 : moveTest 49904 = true := by kernel_check_true
private theorem target49904 : target (flat 49904) = 17098 := of_decide_eq_true (by kernel_check_true)

private theorem move49905 : moveTest 49905 = true := by kernel_check_true
private theorem target49905 : target (flat 49905) = 17102 := of_decide_eq_true (by kernel_check_true)

private theorem move49906 : moveTest 49906 = true := by kernel_check_true
private theorem target49906 : target (flat 49906) = 17099 := of_decide_eq_true (by kernel_check_true)

private theorem move49907 : moveTest 49907 = true := by kernel_check_true
private theorem target49907 : target (flat 49907) = 17087 := of_decide_eq_true (by kernel_check_true)

private theorem move49908 : moveTest 49908 = true := by kernel_check_true
private theorem target49908 : target (flat 49908) = 17094 := of_decide_eq_true (by kernel_check_true)

theorem moves27 (a : ℕ) (lo : 49901 ≤ a) (hi : a < 49909) :
    CheckedAddress a := by
  have choice : a = 49901 ∨ a = 49902 ∨ a = 49903 ∨ a = 49904 ∨ a = 49905 ∨ a = 49906 ∨ a = 49907 ∨ a = 49908 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target49901]
    exact ⟨move49901, price17098⟩
  · unfold CheckedAddress
    rw [target49902]
    exact ⟨move49902, price17102⟩
  · unfold CheckedAddress
    rw [target49903]
    exact ⟨move49903, price17099⟩
  · unfold CheckedAddress
    rw [target49904]
    exact ⟨move49904, price17098⟩
  · unfold CheckedAddress
    rw [target49905]
    exact ⟨move49905, price17102⟩
  · unfold CheckedAddress
    rw [target49906]
    exact ⟨move49906, price17099⟩
  · unfold CheckedAddress
    rw [target49907]
    exact ⟨move49907, price17087⟩
  · unfold CheckedAddress
    rw [target49908]
    exact ⟨move49908, price17094⟩

end Levine.RankThreeLowCharts.Chart242
