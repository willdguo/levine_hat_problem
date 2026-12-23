import Levine.RankThreeLowCharts.Chart236SharedShards.Input
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart236
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48254 : moveTest 48254 = true := by kernel_check_true
private theorem target48254 : target (flat 48254) = 16913 := of_decide_eq_true (by kernel_check_true)

private theorem move48255 : moveTest 48255 = true := by kernel_check_true
private theorem target48255 : target (flat 48255) = 16925 := of_decide_eq_true (by kernel_check_true)

private theorem move48256 : moveTest 48256 = true := by kernel_check_true
private theorem target48256 : target (flat 48256) = 16919 := of_decide_eq_true (by kernel_check_true)

private theorem move48257 : moveTest 48257 = true := by kernel_check_true
private theorem target48257 : target (flat 48257) = 16922 := of_decide_eq_true (by kernel_check_true)

private theorem move48258 : moveTest 48258 = true := by kernel_check_true
private theorem target48258 : target (flat 48258) = 16910 := of_decide_eq_true (by kernel_check_true)

private theorem move48259 : moveTest 48259 = true := by kernel_check_true
private theorem target48259 : target (flat 48259) = 16917 := of_decide_eq_true (by kernel_check_true)

private theorem move48260 : moveTest 48260 = true := by kernel_check_true
private theorem target48260 : target (flat 48260) = 16910 := of_decide_eq_true (by kernel_check_true)

private theorem move48261 : moveTest 48261 = true := by kernel_check_true
private theorem target48261 : target (flat 48261) = 16917 := of_decide_eq_true (by kernel_check_true)

theorem moves12 (a : ℕ) (lo : 48254 ≤ a) (hi : a < 48262) :
    CheckedAddress a := by
  have choice : a = 48254 ∨ a = 48255 ∨ a = 48256 ∨ a = 48257 ∨ a = 48258 ∨ a = 48259 ∨ a = 48260 ∨ a = 48261 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48254]
    exact ⟨move48254, price16913⟩
  · unfold CheckedAddress
    rw [target48255]
    exact ⟨move48255, price16925⟩
  · unfold CheckedAddress
    rw [target48256]
    exact ⟨move48256, price16919⟩
  · unfold CheckedAddress
    rw [target48257]
    exact ⟨move48257, price16922⟩
  · unfold CheckedAddress
    rw [target48258]
    exact ⟨move48258, price16910⟩
  · unfold CheckedAddress
    rw [target48259]
    exact ⟨move48259, price16917⟩
  · unfold CheckedAddress
    rw [target48260]
    exact ⟨move48260, price16910⟩
  · unfold CheckedAddress
    rw [target48261]
    exact ⟨move48261, price16917⟩

end Levine.RankThreeLowCharts.Chart236
