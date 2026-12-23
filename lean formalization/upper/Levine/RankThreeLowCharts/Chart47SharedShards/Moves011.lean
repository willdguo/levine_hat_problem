import Levine.RankThreeLowCharts.Chart47SharedShards.Input
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart47
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move20192 : moveTest 20192 = true := by kernel_check_true
private theorem target20192 : target (flat 20192) = 3902 := of_decide_eq_true (by kernel_check_true)

private theorem move20193 : moveTest 20193 = true := by kernel_check_true
private theorem target20193 : target (flat 20193) = 3881 := of_decide_eq_true (by kernel_check_true)

private theorem move20194 : moveTest 20194 = true := by kernel_check_true
private theorem target20194 : target (flat 20194) = 3874 := of_decide_eq_true (by kernel_check_true)

private theorem move20195 : moveTest 20195 = true := by kernel_check_true
private theorem target20195 : target (flat 20195) = 3911 := of_decide_eq_true (by kernel_check_true)

private theorem move20196 : moveTest 20196 = true := by kernel_check_true
private theorem target20196 : target (flat 20196) = 3853 := of_decide_eq_true (by kernel_check_true)

private theorem move20197 : moveTest 20197 = true := by kernel_check_true
private theorem target20197 : target (flat 20197) = 3895 := of_decide_eq_true (by kernel_check_true)

private theorem move20198 : moveTest 20198 = true := by kernel_check_true
private theorem target20198 : target (flat 20198) = 3871 := of_decide_eq_true (by kernel_check_true)

private theorem move20199 : moveTest 20199 = true := by kernel_check_true
private theorem target20199 : target (flat 20199) = 3908 := of_decide_eq_true (by kernel_check_true)

private theorem move20200 : moveTest 20200 = true := by kernel_check_true
private theorem target20200 : target (flat 20200) = 3862 := of_decide_eq_true (by kernel_check_true)

private theorem move20201 : moveTest 20201 = true := by kernel_check_true
private theorem target20201 : target (flat 20201) = 3850 := of_decide_eq_true (by kernel_check_true)

private theorem move20202 : moveTest 20202 = true := by kernel_check_true
private theorem target20202 : target (flat 20202) = 3892 := of_decide_eq_true (by kernel_check_true)

private theorem move20203 : moveTest 20203 = true := by kernel_check_true
private theorem target20203 : target (flat 20203) = 3866 := of_decide_eq_true (by kernel_check_true)

private theorem move20204 : moveTest 20204 = true := by kernel_check_true
private theorem target20204 : target (flat 20204) = 3904 := of_decide_eq_true (by kernel_check_true)

private theorem move20205 : moveTest 20205 = true := by kernel_check_true
private theorem target20205 : target (flat 20205) = 3859 := of_decide_eq_true (by kernel_check_true)

private theorem move20206 : moveTest 20206 = true := by kernel_check_true
private theorem target20206 : target (flat 20206) = 3900 := of_decide_eq_true (by kernel_check_true)

private theorem move20207 : moveTest 20207 = true := by kernel_check_true
private theorem target20207 : target (flat 20207) = 3858 := of_decide_eq_true (by kernel_check_true)

theorem moves11 (a : ℕ) (lo : 20192 ≤ a) (hi : a < 20208) :
    CheckedAddress a := by
  have choice : a = 20192 ∨ a = 20193 ∨ a = 20194 ∨ a = 20195 ∨ a = 20196 ∨ a = 20197 ∨ a = 20198 ∨ a = 20199 ∨ a = 20200 ∨ a = 20201 ∨ a = 20202 ∨ a = 20203 ∨ a = 20204 ∨ a = 20205 ∨ a = 20206 ∨ a = 20207 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target20192]
    exact ⟨move20192, price3902⟩
  · unfold CheckedAddress
    rw [target20193]
    exact ⟨move20193, price3881⟩
  · unfold CheckedAddress
    rw [target20194]
    exact ⟨move20194, price3874⟩
  · unfold CheckedAddress
    rw [target20195]
    exact ⟨move20195, price3911⟩
  · unfold CheckedAddress
    rw [target20196]
    exact ⟨move20196, price3853⟩
  · unfold CheckedAddress
    rw [target20197]
    exact ⟨move20197, price3895⟩
  · unfold CheckedAddress
    rw [target20198]
    exact ⟨move20198, price3871⟩
  · unfold CheckedAddress
    rw [target20199]
    exact ⟨move20199, price3908⟩
  · unfold CheckedAddress
    rw [target20200]
    exact ⟨move20200, price3862⟩
  · unfold CheckedAddress
    rw [target20201]
    exact ⟨move20201, price3850⟩
  · unfold CheckedAddress
    rw [target20202]
    exact ⟨move20202, price3892⟩
  · unfold CheckedAddress
    rw [target20203]
    exact ⟨move20203, price3866⟩
  · unfold CheckedAddress
    rw [target20204]
    exact ⟨move20204, price3904⟩
  · unfold CheckedAddress
    rw [target20205]
    exact ⟨move20205, price3859⟩
  · unfold CheckedAddress
    rw [target20206]
    exact ⟨move20206, price3900⟩
  · unfold CheckedAddress
    rw [target20207]
    exact ⟨move20207, price3858⟩

end Levine.RankThreeLowCharts.Chart47
