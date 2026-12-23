import Levine.RankThreeLowCharts.Chart239SharedShards.Input
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart239
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48616 : moveTest 48616 = true := by kernel_check_true
private theorem target48616 : target (flat 48616) = 16960 := of_decide_eq_true (by kernel_check_true)

private theorem move48617 : moveTest 48617 = true := by kernel_check_true
private theorem target48617 : target (flat 48617) = 16946 := of_decide_eq_true (by kernel_check_true)

private theorem move48618 : moveTest 48618 = true := by kernel_check_true
private theorem target48618 : target (flat 48618) = 16937 := of_decide_eq_true (by kernel_check_true)

private theorem move48619 : moveTest 48619 = true := by kernel_check_true
private theorem target48619 : target (flat 48619) = 16966 := of_decide_eq_true (by kernel_check_true)

private theorem move48620 : moveTest 48620 = true := by kernel_check_true
private theorem target48620 : target (flat 48620) = 16978 := of_decide_eq_true (by kernel_check_true)

private theorem move48621 : moveTest 48621 = true := by kernel_check_true
private theorem target48621 : target (flat 48621) = 16966 := of_decide_eq_true (by kernel_check_true)

private theorem move48622 : moveTest 48622 = true := by kernel_check_true
private theorem target48622 : target (flat 48622) = 16978 := of_decide_eq_true (by kernel_check_true)

private theorem move48623 : moveTest 48623 = true := by kernel_check_true
private theorem target48623 : target (flat 48623) = 16988 := of_decide_eq_true (by kernel_check_true)

private theorem move48624 : moveTest 48624 = true := by kernel_check_true
private theorem target48624 : target (flat 48624) = 16965 := of_decide_eq_true (by kernel_check_true)

private theorem move48625 : moveTest 48625 = true := by kernel_check_true
private theorem target48625 : target (flat 48625) = 16951 := of_decide_eq_true (by kernel_check_true)

private theorem move48626 : moveTest 48626 = true := by kernel_check_true
private theorem target48626 : target (flat 48626) = 17009 := of_decide_eq_true (by kernel_check_true)

private theorem move48627 : moveTest 48627 = true := by kernel_check_true
private theorem target48627 : target (flat 48627) = 17002 := of_decide_eq_true (by kernel_check_true)

private theorem move48628 : moveTest 48628 = true := by kernel_check_true
private theorem target48628 : target (flat 48628) = 16988 := of_decide_eq_true (by kernel_check_true)

private theorem move48629 : moveTest 48629 = true := by kernel_check_true
private theorem target48629 : target (flat 48629) = 16965 := of_decide_eq_true (by kernel_check_true)

private theorem move48630 : moveTest 48630 = true := by kernel_check_true
private theorem target48630 : target (flat 48630) = 16951 := of_decide_eq_true (by kernel_check_true)

private theorem move48631 : moveTest 48631 = true := by kernel_check_true
private theorem target48631 : target (flat 48631) = 17002 := of_decide_eq_true (by kernel_check_true)

theorem moves14 (a : ℕ) (lo : 48616 ≤ a) (hi : a < 48632) :
    CheckedAddress a := by
  have choice : a = 48616 ∨ a = 48617 ∨ a = 48618 ∨ a = 48619 ∨ a = 48620 ∨ a = 48621 ∨ a = 48622 ∨ a = 48623 ∨ a = 48624 ∨ a = 48625 ∨ a = 48626 ∨ a = 48627 ∨ a = 48628 ∨ a = 48629 ∨ a = 48630 ∨ a = 48631 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48616]
    exact ⟨move48616, price16960⟩
  · unfold CheckedAddress
    rw [target48617]
    exact ⟨move48617, price16946⟩
  · unfold CheckedAddress
    rw [target48618]
    exact ⟨move48618, price16937⟩
  · unfold CheckedAddress
    rw [target48619]
    exact ⟨move48619, price16966⟩
  · unfold CheckedAddress
    rw [target48620]
    exact ⟨move48620, price16978⟩
  · unfold CheckedAddress
    rw [target48621]
    exact ⟨move48621, price16966⟩
  · unfold CheckedAddress
    rw [target48622]
    exact ⟨move48622, price16978⟩
  · unfold CheckedAddress
    rw [target48623]
    exact ⟨move48623, price16988⟩
  · unfold CheckedAddress
    rw [target48624]
    exact ⟨move48624, price16965⟩
  · unfold CheckedAddress
    rw [target48625]
    exact ⟨move48625, price16951⟩
  · unfold CheckedAddress
    rw [target48626]
    exact ⟨move48626, price17009⟩
  · unfold CheckedAddress
    rw [target48627]
    exact ⟨move48627, price17002⟩
  · unfold CheckedAddress
    rw [target48628]
    exact ⟨move48628, price16988⟩
  · unfold CheckedAddress
    rw [target48629]
    exact ⟨move48629, price16965⟩
  · unfold CheckedAddress
    rw [target48630]
    exact ⟨move48630, price16951⟩
  · unfold CheckedAddress
    rw [target48631]
    exact ⟨move48631, price17002⟩

end Levine.RankThreeLowCharts.Chart239
