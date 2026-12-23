import Levine.RankThreeLowCharts.Chart642SharedShards.Input
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices005

namespace Levine.RankThreeLowCharts.Chart642
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move88897 : moveTest 88897 = true := by kernel_check_true
private theorem target88897 : target (flat 88897) = 36238 := of_decide_eq_true (by kernel_check_true)

private theorem move88898 : moveTest 88898 = true := by kernel_check_true
private theorem target88898 : target (flat 88898) = 36230 := of_decide_eq_true (by kernel_check_true)

private theorem move88899 : moveTest 88899 = true := by kernel_check_true
private theorem target88899 : target (flat 88899) = 36239 := of_decide_eq_true (by kernel_check_true)

private theorem move88900 : moveTest 88900 = true := by kernel_check_true
private theorem target88900 : target (flat 88900) = 36237 := of_decide_eq_true (by kernel_check_true)

private theorem move88901 : moveTest 88901 = true := by kernel_check_true
private theorem target88901 : target (flat 88901) = 36239 := of_decide_eq_true (by kernel_check_true)

private theorem move88902 : moveTest 88902 = true := by kernel_check_true
private theorem target88902 : target (flat 88902) = 36240 := of_decide_eq_true (by kernel_check_true)

private theorem move88903 : moveTest 88903 = true := by kernel_check_true
private theorem target88903 : target (flat 88903) = 36241 := of_decide_eq_true (by kernel_check_true)

private theorem move88904 : moveTest 88904 = true := by kernel_check_true
private theorem target88904 : target (flat 88904) = 36232 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 88897 ≤ a) (hi : a < 88905) :
    CheckedAddress a := by
  have choice : a = 88897 ∨ a = 88898 ∨ a = 88899 ∨ a = 88900 ∨ a = 88901 ∨ a = 88902 ∨ a = 88903 ∨ a = 88904 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target88897]
    exact ⟨move88897, price36238⟩
  · unfold CheckedAddress
    rw [target88898]
    exact ⟨move88898, price36230⟩
  · unfold CheckedAddress
    rw [target88899]
    exact ⟨move88899, price36239⟩
  · unfold CheckedAddress
    rw [target88900]
    exact ⟨move88900, price36237⟩
  · unfold CheckedAddress
    rw [target88901]
    exact ⟨move88901, price36239⟩
  · unfold CheckedAddress
    rw [target88902]
    exact ⟨move88902, price36240⟩
  · unfold CheckedAddress
    rw [target88903]
    exact ⟨move88903, price36241⟩
  · unfold CheckedAddress
    rw [target88904]
    exact ⟨move88904, price36232⟩

end Levine.RankThreeLowCharts.Chart642
