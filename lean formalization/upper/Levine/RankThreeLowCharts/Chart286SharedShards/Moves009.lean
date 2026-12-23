import Levine.RankThreeLowCharts.Chart286SharedShards.Input
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart286
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57617 : moveTest 57617 = true := by kernel_check_true
private theorem target57617 : target (flat 57617) = 19083 := of_decide_eq_true (by kernel_check_true)

private theorem move57618 : moveTest 57618 = true := by kernel_check_true
private theorem target57618 : target (flat 57618) = 19083 := of_decide_eq_true (by kernel_check_true)

private theorem move57619 : moveTest 57619 = true := by kernel_check_true
private theorem target57619 : target (flat 57619) = 19083 := of_decide_eq_true (by kernel_check_true)

private theorem move57620 : moveTest 57620 = true := by kernel_check_true
private theorem target57620 : target (flat 57620) = 19083 := of_decide_eq_true (by kernel_check_true)

private theorem move57621 : moveTest 57621 = true := by kernel_check_true
private theorem target57621 : target (flat 57621) = 19085 := of_decide_eq_true (by kernel_check_true)

private theorem move57622 : moveTest 57622 = true := by kernel_check_true
private theorem target57622 : target (flat 57622) = 19085 := of_decide_eq_true (by kernel_check_true)

private theorem move57623 : moveTest 57623 = true := by kernel_check_true
private theorem target57623 : target (flat 57623) = 19056 := of_decide_eq_true (by kernel_check_true)

private theorem move57624 : moveTest 57624 = true := by kernel_check_true
private theorem target57624 : target (flat 57624) = 19056 := of_decide_eq_true (by kernel_check_true)

private theorem move57625 : moveTest 57625 = true := by kernel_check_true
private theorem target57625 : target (flat 57625) = 19077 := of_decide_eq_true (by kernel_check_true)

private theorem move57626 : moveTest 57626 = true := by kernel_check_true
private theorem target57626 : target (flat 57626) = 19077 := of_decide_eq_true (by kernel_check_true)

private theorem move57627 : moveTest 57627 = true := by kernel_check_true
private theorem target57627 : target (flat 57627) = 19079 := of_decide_eq_true (by kernel_check_true)

private theorem move57628 : moveTest 57628 = true := by kernel_check_true
private theorem target57628 : target (flat 57628) = 19079 := of_decide_eq_true (by kernel_check_true)

private theorem move57629 : moveTest 57629 = true := by kernel_check_true
private theorem target57629 : target (flat 57629) = 19036 := of_decide_eq_true (by kernel_check_true)

private theorem move57630 : moveTest 57630 = true := by kernel_check_true
private theorem target57630 : target (flat 57630) = 19036 := of_decide_eq_true (by kernel_check_true)

private theorem move57631 : moveTest 57631 = true := by kernel_check_true
private theorem target57631 : target (flat 57631) = 19044 := of_decide_eq_true (by kernel_check_true)

private theorem move57632 : moveTest 57632 = true := by kernel_check_true
private theorem target57632 : target (flat 57632) = 19031 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 57617 ≤ a) (hi : a < 57633) :
    CheckedAddress a := by
  have choice : a = 57617 ∨ a = 57618 ∨ a = 57619 ∨ a = 57620 ∨ a = 57621 ∨ a = 57622 ∨ a = 57623 ∨ a = 57624 ∨ a = 57625 ∨ a = 57626 ∨ a = 57627 ∨ a = 57628 ∨ a = 57629 ∨ a = 57630 ∨ a = 57631 ∨ a = 57632 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57617]
    exact ⟨move57617, price19083⟩
  · unfold CheckedAddress
    rw [target57618]
    exact ⟨move57618, price19083⟩
  · unfold CheckedAddress
    rw [target57619]
    exact ⟨move57619, price19083⟩
  · unfold CheckedAddress
    rw [target57620]
    exact ⟨move57620, price19083⟩
  · unfold CheckedAddress
    rw [target57621]
    exact ⟨move57621, price19085⟩
  · unfold CheckedAddress
    rw [target57622]
    exact ⟨move57622, price19085⟩
  · unfold CheckedAddress
    rw [target57623]
    exact ⟨move57623, price19056⟩
  · unfold CheckedAddress
    rw [target57624]
    exact ⟨move57624, price19056⟩
  · unfold CheckedAddress
    rw [target57625]
    exact ⟨move57625, price19077⟩
  · unfold CheckedAddress
    rw [target57626]
    exact ⟨move57626, price19077⟩
  · unfold CheckedAddress
    rw [target57627]
    exact ⟨move57627, price19079⟩
  · unfold CheckedAddress
    rw [target57628]
    exact ⟨move57628, price19079⟩
  · unfold CheckedAddress
    rw [target57629]
    exact ⟨move57629, price19036⟩
  · unfold CheckedAddress
    rw [target57630]
    exact ⟨move57630, price19036⟩
  · unfold CheckedAddress
    rw [target57631]
    exact ⟨move57631, price19044⟩
  · unfold CheckedAddress
    rw [target57632]
    exact ⟨move57632, price19031⟩

end Levine.RankThreeLowCharts.Chart286
