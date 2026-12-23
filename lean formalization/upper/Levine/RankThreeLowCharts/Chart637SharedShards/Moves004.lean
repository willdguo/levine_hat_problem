import Levine.RankThreeLowCharts.Chart637SharedShards.Input
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart637
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move88701 : moveTest 88701 = true := by kernel_check_true
private theorem target88701 : target (flat 88701) = 36124 := of_decide_eq_true (by kernel_check_true)

private theorem move88702 : moveTest 88702 = true := by kernel_check_true
private theorem target88702 : target (flat 88702) = 36125 := of_decide_eq_true (by kernel_check_true)

private theorem move88703 : moveTest 88703 = true := by kernel_check_true
private theorem target88703 : target (flat 88703) = 36134 := of_decide_eq_true (by kernel_check_true)

private theorem move88704 : moveTest 88704 = true := by kernel_check_true
private theorem target88704 : target (flat 88704) = 36170 := of_decide_eq_true (by kernel_check_true)

private theorem move88705 : moveTest 88705 = true := by kernel_check_true
private theorem target88705 : target (flat 88705) = 36163 := of_decide_eq_true (by kernel_check_true)

private theorem move88706 : moveTest 88706 = true := by kernel_check_true
private theorem target88706 : target (flat 88706) = 36142 := of_decide_eq_true (by kernel_check_true)

private theorem move88707 : moveTest 88707 = true := by kernel_check_true
private theorem target88707 : target (flat 88707) = 36137 := of_decide_eq_true (by kernel_check_true)

private theorem move88708 : moveTest 88708 = true := by kernel_check_true
private theorem target88708 : target (flat 88708) = 36176 := of_decide_eq_true (by kernel_check_true)

private theorem move88709 : moveTest 88709 = true := by kernel_check_true
private theorem target88709 : target (flat 88709) = 36177 := of_decide_eq_true (by kernel_check_true)

private theorem move88710 : moveTest 88710 = true := by kernel_check_true
private theorem target88710 : target (flat 88710) = 36171 := of_decide_eq_true (by kernel_check_true)

private theorem move88711 : moveTest 88711 = true := by kernel_check_true
private theorem target88711 : target (flat 88711) = 36165 := of_decide_eq_true (by kernel_check_true)

private theorem move88712 : moveTest 88712 = true := by kernel_check_true
private theorem target88712 : target (flat 88712) = 36176 := of_decide_eq_true (by kernel_check_true)

private theorem move88713 : moveTest 88713 = true := by kernel_check_true
private theorem target88713 : target (flat 88713) = 36153 := of_decide_eq_true (by kernel_check_true)

private theorem move88714 : moveTest 88714 = true := by kernel_check_true
private theorem target88714 : target (flat 88714) = 36187 := of_decide_eq_true (by kernel_check_true)

private theorem move88715 : moveTest 88715 = true := by kernel_check_true
private theorem target88715 : target (flat 88715) = 36188 := of_decide_eq_true (by kernel_check_true)

private theorem move88716 : moveTest 88716 = true := by kernel_check_true
private theorem target88716 : target (flat 88716) = 36188 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 88701 ≤ a) (hi : a < 88717) :
    CheckedAddress a := by
  have choice : a = 88701 ∨ a = 88702 ∨ a = 88703 ∨ a = 88704 ∨ a = 88705 ∨ a = 88706 ∨ a = 88707 ∨ a = 88708 ∨ a = 88709 ∨ a = 88710 ∨ a = 88711 ∨ a = 88712 ∨ a = 88713 ∨ a = 88714 ∨ a = 88715 ∨ a = 88716 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target88701]
    exact ⟨move88701, price36124⟩
  · unfold CheckedAddress
    rw [target88702]
    exact ⟨move88702, price36125⟩
  · unfold CheckedAddress
    rw [target88703]
    exact ⟨move88703, price36134⟩
  · unfold CheckedAddress
    rw [target88704]
    exact ⟨move88704, price36170⟩
  · unfold CheckedAddress
    rw [target88705]
    exact ⟨move88705, price36163⟩
  · unfold CheckedAddress
    rw [target88706]
    exact ⟨move88706, price36142⟩
  · unfold CheckedAddress
    rw [target88707]
    exact ⟨move88707, price36137⟩
  · unfold CheckedAddress
    rw [target88708]
    exact ⟨move88708, price36176⟩
  · unfold CheckedAddress
    rw [target88709]
    exact ⟨move88709, price36177⟩
  · unfold CheckedAddress
    rw [target88710]
    exact ⟨move88710, price36171⟩
  · unfold CheckedAddress
    rw [target88711]
    exact ⟨move88711, price36165⟩
  · unfold CheckedAddress
    rw [target88712]
    exact ⟨move88712, price36176⟩
  · unfold CheckedAddress
    rw [target88713]
    exact ⟨move88713, price36153⟩
  · unfold CheckedAddress
    rw [target88714]
    exact ⟨move88714, price36187⟩
  · unfold CheckedAddress
    rw [target88715]
    exact ⟨move88715, price36188⟩
  · unfold CheckedAddress
    rw [target88716]
    exact ⟨move88716, price36188⟩

end Levine.RankThreeLowCharts.Chart637
