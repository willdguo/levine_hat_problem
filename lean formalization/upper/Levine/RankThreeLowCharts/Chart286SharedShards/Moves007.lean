import Levine.RankThreeLowCharts.Chart286SharedShards.Input
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart286
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57585 : moveTest 57585 = true := by kernel_check_true
private theorem target57585 : target (flat 57585) = 19073 := of_decide_eq_true (by kernel_check_true)

private theorem move57586 : moveTest 57586 = true := by kernel_check_true
private theorem target57586 : target (flat 57586) = 19073 := of_decide_eq_true (by kernel_check_true)

private theorem move57587 : moveTest 57587 = true := by kernel_check_true
private theorem target57587 : target (flat 57587) = 19062 := of_decide_eq_true (by kernel_check_true)

private theorem move57588 : moveTest 57588 = true := by kernel_check_true
private theorem target57588 : target (flat 57588) = 19062 := of_decide_eq_true (by kernel_check_true)

private theorem move57589 : moveTest 57589 = true := by kernel_check_true
private theorem target57589 : target (flat 57589) = 19054 := of_decide_eq_true (by kernel_check_true)

private theorem move57590 : moveTest 57590 = true := by kernel_check_true
private theorem target57590 : target (flat 57590) = 19049 := of_decide_eq_true (by kernel_check_true)

private theorem move57591 : moveTest 57591 = true := by kernel_check_true
private theorem target57591 : target (flat 57591) = 19054 := of_decide_eq_true (by kernel_check_true)

private theorem move57592 : moveTest 57592 = true := by kernel_check_true
private theorem target57592 : target (flat 57592) = 19049 := of_decide_eq_true (by kernel_check_true)

private theorem move57593 : moveTest 57593 = true := by kernel_check_true
private theorem target57593 : target (flat 57593) = 19081 := of_decide_eq_true (by kernel_check_true)

private theorem move57594 : moveTest 57594 = true := by kernel_check_true
private theorem target57594 : target (flat 57594) = 19081 := of_decide_eq_true (by kernel_check_true)

private theorem move57595 : moveTest 57595 = true := by kernel_check_true
private theorem target57595 : target (flat 57595) = 19053 := of_decide_eq_true (by kernel_check_true)

private theorem move57596 : moveTest 57596 = true := by kernel_check_true
private theorem target57596 : target (flat 57596) = 19053 := of_decide_eq_true (by kernel_check_true)

private theorem move57597 : moveTest 57597 = true := by kernel_check_true
private theorem target57597 : target (flat 57597) = 19069 := of_decide_eq_true (by kernel_check_true)

private theorem move57598 : moveTest 57598 = true := by kernel_check_true
private theorem target57598 : target (flat 57598) = 19069 := of_decide_eq_true (by kernel_check_true)

private theorem move57599 : moveTest 57599 = true := by kernel_check_true
private theorem target57599 : target (flat 57599) = 19067 := of_decide_eq_true (by kernel_check_true)

private theorem move57600 : moveTest 57600 = true := by kernel_check_true
private theorem target57600 : target (flat 57600) = 19051 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 57585 ≤ a) (hi : a < 57601) :
    CheckedAddress a := by
  have choice : a = 57585 ∨ a = 57586 ∨ a = 57587 ∨ a = 57588 ∨ a = 57589 ∨ a = 57590 ∨ a = 57591 ∨ a = 57592 ∨ a = 57593 ∨ a = 57594 ∨ a = 57595 ∨ a = 57596 ∨ a = 57597 ∨ a = 57598 ∨ a = 57599 ∨ a = 57600 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57585]
    exact ⟨move57585, price19073⟩
  · unfold CheckedAddress
    rw [target57586]
    exact ⟨move57586, price19073⟩
  · unfold CheckedAddress
    rw [target57587]
    exact ⟨move57587, price19062⟩
  · unfold CheckedAddress
    rw [target57588]
    exact ⟨move57588, price19062⟩
  · unfold CheckedAddress
    rw [target57589]
    exact ⟨move57589, price19054⟩
  · unfold CheckedAddress
    rw [target57590]
    exact ⟨move57590, price19049⟩
  · unfold CheckedAddress
    rw [target57591]
    exact ⟨move57591, price19054⟩
  · unfold CheckedAddress
    rw [target57592]
    exact ⟨move57592, price19049⟩
  · unfold CheckedAddress
    rw [target57593]
    exact ⟨move57593, price19081⟩
  · unfold CheckedAddress
    rw [target57594]
    exact ⟨move57594, price19081⟩
  · unfold CheckedAddress
    rw [target57595]
    exact ⟨move57595, price19053⟩
  · unfold CheckedAddress
    rw [target57596]
    exact ⟨move57596, price19053⟩
  · unfold CheckedAddress
    rw [target57597]
    exact ⟨move57597, price19069⟩
  · unfold CheckedAddress
    rw [target57598]
    exact ⟨move57598, price19069⟩
  · unfold CheckedAddress
    rw [target57599]
    exact ⟨move57599, price19067⟩
  · unfold CheckedAddress
    rw [target57600]
    exact ⟨move57600, price19051⟩

end Levine.RankThreeLowCharts.Chart286
