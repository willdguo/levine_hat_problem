import Levine.RankThreeLowCharts.Chart1472SharedShards.Input
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart1472
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move114851 : moveTest 114851 = true := by kernel_check_true
private theorem target114851 : target (flat 114851) = 50188 := of_decide_eq_true (by kernel_check_true)

private theorem move114852 : moveTest 114852 = true := by kernel_check_true
private theorem target114852 : target (flat 114852) = 50169 := of_decide_eq_true (by kernel_check_true)

private theorem move114853 : moveTest 114853 = true := by kernel_check_true
private theorem target114853 : target (flat 114853) = 50168 := of_decide_eq_true (by kernel_check_true)

private theorem move114854 : moveTest 114854 = true := by kernel_check_true
private theorem target114854 : target (flat 114854) = 50188 := of_decide_eq_true (by kernel_check_true)

private theorem move114855 : moveTest 114855 = true := by kernel_check_true
private theorem target114855 : target (flat 114855) = 50136 := of_decide_eq_true (by kernel_check_true)

private theorem move114856 : moveTest 114856 = true := by kernel_check_true
private theorem target114856 : target (flat 114856) = 50146 := of_decide_eq_true (by kernel_check_true)

private theorem move114857 : moveTest 114857 = true := by kernel_check_true
private theorem target114857 : target (flat 114857) = 50176 := of_decide_eq_true (by kernel_check_true)

private theorem move114858 : moveTest 114858 = true := by kernel_check_true
private theorem target114858 : target (flat 114858) = 50137 := of_decide_eq_true (by kernel_check_true)

private theorem move114859 : moveTest 114859 = true := by kernel_check_true
private theorem target114859 : target (flat 114859) = 50145 := of_decide_eq_true (by kernel_check_true)

private theorem move114860 : moveTest 114860 = true := by kernel_check_true
private theorem target114860 : target (flat 114860) = 50177 := of_decide_eq_true (by kernel_check_true)

private theorem move114861 : moveTest 114861 = true := by kernel_check_true
private theorem target114861 : target (flat 114861) = 50135 := of_decide_eq_true (by kernel_check_true)

private theorem move114862 : moveTest 114862 = true := by kernel_check_true
private theorem target114862 : target (flat 114862) = 50144 := of_decide_eq_true (by kernel_check_true)

private theorem move114863 : moveTest 114863 = true := by kernel_check_true
private theorem target114863 : target (flat 114863) = 50190 := of_decide_eq_true (by kernel_check_true)

private theorem move114864 : moveTest 114864 = true := by kernel_check_true
private theorem target114864 : target (flat 114864) = 50175 := of_decide_eq_true (by kernel_check_true)

private theorem move114865 : moveTest 114865 = true := by kernel_check_true
private theorem target114865 : target (flat 114865) = 50192 := of_decide_eq_true (by kernel_check_true)

private theorem move114866 : moveTest 114866 = true := by kernel_check_true
private theorem target114866 : target (flat 114866) = 50191 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 114851 ≤ a) (hi : a < 114867) :
    CheckedAddress a := by
  have choice : a = 114851 ∨ a = 114852 ∨ a = 114853 ∨ a = 114854 ∨ a = 114855 ∨ a = 114856 ∨ a = 114857 ∨ a = 114858 ∨ a = 114859 ∨ a = 114860 ∨ a = 114861 ∨ a = 114862 ∨ a = 114863 ∨ a = 114864 ∨ a = 114865 ∨ a = 114866 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target114851]
    exact ⟨move114851, price50188⟩
  · unfold CheckedAddress
    rw [target114852]
    exact ⟨move114852, price50169⟩
  · unfold CheckedAddress
    rw [target114853]
    exact ⟨move114853, price50168⟩
  · unfold CheckedAddress
    rw [target114854]
    exact ⟨move114854, price50188⟩
  · unfold CheckedAddress
    rw [target114855]
    exact ⟨move114855, price50136⟩
  · unfold CheckedAddress
    rw [target114856]
    exact ⟨move114856, price50146⟩
  · unfold CheckedAddress
    rw [target114857]
    exact ⟨move114857, price50176⟩
  · unfold CheckedAddress
    rw [target114858]
    exact ⟨move114858, price50137⟩
  · unfold CheckedAddress
    rw [target114859]
    exact ⟨move114859, price50145⟩
  · unfold CheckedAddress
    rw [target114860]
    exact ⟨move114860, price50177⟩
  · unfold CheckedAddress
    rw [target114861]
    exact ⟨move114861, price50135⟩
  · unfold CheckedAddress
    rw [target114862]
    exact ⟨move114862, price50144⟩
  · unfold CheckedAddress
    rw [target114863]
    exact ⟨move114863, price50190⟩
  · unfold CheckedAddress
    rw [target114864]
    exact ⟨move114864, price50175⟩
  · unfold CheckedAddress
    rw [target114865]
    exact ⟨move114865, price50192⟩
  · unfold CheckedAddress
    rw [target114866]
    exact ⟨move114866, price50191⟩

end Levine.RankThreeLowCharts.Chart1472
