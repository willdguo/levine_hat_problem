import Levine.RankThreeLowCharts.Chart239SharedShards.Input
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart239
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48696 : moveTest 48696 = true := by kernel_check_true
private theorem target48696 : target (flat 48696) = 16963 := of_decide_eq_true (by kernel_check_true)

private theorem move48697 : moveTest 48697 = true := by kernel_check_true
private theorem target48697 : target (flat 48697) = 17003 := of_decide_eq_true (by kernel_check_true)

private theorem move48698 : moveTest 48698 = true := by kernel_check_true
private theorem target48698 : target (flat 48698) = 17000 := of_decide_eq_true (by kernel_check_true)

private theorem move48699 : moveTest 48699 = true := by kernel_check_true
private theorem target48699 : target (flat 48699) = 16935 := of_decide_eq_true (by kernel_check_true)

private theorem move48700 : moveTest 48700 = true := by kernel_check_true
private theorem target48700 : target (flat 48700) = 16964 := of_decide_eq_true (by kernel_check_true)

private theorem move48701 : moveTest 48701 = true := by kernel_check_true
private theorem target48701 : target (flat 48701) = 16976 := of_decide_eq_true (by kernel_check_true)

private theorem move48702 : moveTest 48702 = true := by kernel_check_true
private theorem target48702 : target (flat 48702) = 16964 := of_decide_eq_true (by kernel_check_true)

private theorem move48703 : moveTest 48703 = true := by kernel_check_true
private theorem target48703 : target (flat 48703) = 16976 := of_decide_eq_true (by kernel_check_true)

private theorem move48704 : moveTest 48704 = true := by kernel_check_true
private theorem target48704 : target (flat 48704) = 16961 := of_decide_eq_true (by kernel_check_true)

private theorem move48705 : moveTest 48705 = true := by kernel_check_true
private theorem target48705 : target (flat 48705) = 16960 := of_decide_eq_true (by kernel_check_true)

theorem moves19 (a : ℕ) (lo : 48696 ≤ a) (hi : a < 48706) :
    CheckedAddress a := by
  have choice : a = 48696 ∨ a = 48697 ∨ a = 48698 ∨ a = 48699 ∨ a = 48700 ∨ a = 48701 ∨ a = 48702 ∨ a = 48703 ∨ a = 48704 ∨ a = 48705 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48696]
    exact ⟨move48696, price16963⟩
  · unfold CheckedAddress
    rw [target48697]
    exact ⟨move48697, price17003⟩
  · unfold CheckedAddress
    rw [target48698]
    exact ⟨move48698, price17000⟩
  · unfold CheckedAddress
    rw [target48699]
    exact ⟨move48699, price16935⟩
  · unfold CheckedAddress
    rw [target48700]
    exact ⟨move48700, price16964⟩
  · unfold CheckedAddress
    rw [target48701]
    exact ⟨move48701, price16976⟩
  · unfold CheckedAddress
    rw [target48702]
    exact ⟨move48702, price16964⟩
  · unfold CheckedAddress
    rw [target48703]
    exact ⟨move48703, price16976⟩
  · unfold CheckedAddress
    rw [target48704]
    exact ⟨move48704, price16961⟩
  · unfold CheckedAddress
    rw [target48705]
    exact ⟨move48705, price16960⟩

end Levine.RankThreeLowCharts.Chart239
