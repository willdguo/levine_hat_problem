import Levine.RankThreeLowCharts.Chart1027SharedShards.Input
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices026
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices027

namespace Levine.RankThreeLowCharts.Chart1027
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move104818 : moveTest 104818 = true := by kernel_check_true
private theorem target104818 : target (flat 104818) = 45145 := of_decide_eq_true (by kernel_check_true)

private theorem move104819 : moveTest 104819 = true := by kernel_check_true
private theorem target104819 : target (flat 104819) = 45171 := of_decide_eq_true (by kernel_check_true)

private theorem move104820 : moveTest 104820 = true := by kernel_check_true
private theorem target104820 : target (flat 104820) = 45170 := of_decide_eq_true (by kernel_check_true)

private theorem move104821 : moveTest 104821 = true := by kernel_check_true
private theorem target104821 : target (flat 104821) = 45140 := of_decide_eq_true (by kernel_check_true)

private theorem move104822 : moveTest 104822 = true := by kernel_check_true
private theorem target104822 : target (flat 104822) = 45138 := of_decide_eq_true (by kernel_check_true)

private theorem move104823 : moveTest 104823 = true := by kernel_check_true
private theorem target104823 : target (flat 104823) = 45169 := of_decide_eq_true (by kernel_check_true)

private theorem move104824 : moveTest 104824 = true := by kernel_check_true
private theorem target104824 : target (flat 104824) = 45168 := of_decide_eq_true (by kernel_check_true)

private theorem move104825 : moveTest 104825 = true := by kernel_check_true
private theorem target104825 : target (flat 104825) = 45121 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 104818 ≤ a) (hi : a < 104826) :
    CheckedAddress a := by
  have choice : a = 104818 ∨ a = 104819 ∨ a = 104820 ∨ a = 104821 ∨ a = 104822 ∨ a = 104823 ∨ a = 104824 ∨ a = 104825 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target104818]
    exact ⟨move104818, price45145⟩
  · unfold CheckedAddress
    rw [target104819]
    exact ⟨move104819, price45171⟩
  · unfold CheckedAddress
    rw [target104820]
    exact ⟨move104820, price45170⟩
  · unfold CheckedAddress
    rw [target104821]
    exact ⟨move104821, price45140⟩
  · unfold CheckedAddress
    rw [target104822]
    exact ⟨move104822, price45138⟩
  · unfold CheckedAddress
    rw [target104823]
    exact ⟨move104823, price45169⟩
  · unfold CheckedAddress
    rw [target104824]
    exact ⟨move104824, price45168⟩
  · unfold CheckedAddress
    rw [target104825]
    exact ⟨move104825, price45121⟩

end Levine.RankThreeLowCharts.Chart1027
