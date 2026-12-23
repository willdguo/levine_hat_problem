import Levine.RankThreeLowCharts.Chart47SharedShards.Input
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart47
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move20032 : moveTest 20032 = true := by kernel_check_true
private theorem target20032 : target (flat 20032) = 3882 := of_decide_eq_true (by kernel_check_true)

private theorem move20033 : moveTest 20033 = true := by kernel_check_true
private theorem target20033 : target (flat 20033) = 3918 := of_decide_eq_true (by kernel_check_true)

private theorem move20034 : moveTest 20034 = true := by kernel_check_true
private theorem target20034 : target (flat 20034) = 3882 := of_decide_eq_true (by kernel_check_true)

private theorem move20035 : moveTest 20035 = true := by kernel_check_true
private theorem target20035 : target (flat 20035) = 3918 := of_decide_eq_true (by kernel_check_true)

private theorem move20036 : moveTest 20036 = true := by kernel_check_true
private theorem target20036 : target (flat 20036) = 3855 := of_decide_eq_true (by kernel_check_true)

private theorem move20037 : moveTest 20037 = true := by kernel_check_true
private theorem target20037 : target (flat 20037) = 3897 := of_decide_eq_true (by kernel_check_true)

private theorem move20038 : moveTest 20038 = true := by kernel_check_true
private theorem target20038 : target (flat 20038) = 3882 := of_decide_eq_true (by kernel_check_true)

private theorem move20039 : moveTest 20039 = true := by kernel_check_true
private theorem target20039 : target (flat 20039) = 3918 := of_decide_eq_true (by kernel_check_true)

private theorem move20040 : moveTest 20040 = true := by kernel_check_true
private theorem target20040 : target (flat 20040) = 3882 := of_decide_eq_true (by kernel_check_true)

private theorem move20041 : moveTest 20041 = true := by kernel_check_true
private theorem target20041 : target (flat 20041) = 3918 := of_decide_eq_true (by kernel_check_true)

private theorem move20042 : moveTest 20042 = true := by kernel_check_true
private theorem target20042 : target (flat 20042) = 3855 := of_decide_eq_true (by kernel_check_true)

private theorem move20043 : moveTest 20043 = true := by kernel_check_true
private theorem target20043 : target (flat 20043) = 3897 := of_decide_eq_true (by kernel_check_true)

private theorem move20044 : moveTest 20044 = true := by kernel_check_true
private theorem target20044 : target (flat 20044) = 3885 := of_decide_eq_true (by kernel_check_true)

private theorem move20045 : moveTest 20045 = true := by kernel_check_true
private theorem target20045 : target (flat 20045) = 3921 := of_decide_eq_true (by kernel_check_true)

private theorem move20046 : moveTest 20046 = true := by kernel_check_true
private theorem target20046 : target (flat 20046) = 3885 := of_decide_eq_true (by kernel_check_true)

private theorem move20047 : moveTest 20047 = true := by kernel_check_true
private theorem target20047 : target (flat 20047) = 3921 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 20032 ≤ a) (hi : a < 20048) :
    CheckedAddress a := by
  have choice : a = 20032 ∨ a = 20033 ∨ a = 20034 ∨ a = 20035 ∨ a = 20036 ∨ a = 20037 ∨ a = 20038 ∨ a = 20039 ∨ a = 20040 ∨ a = 20041 ∨ a = 20042 ∨ a = 20043 ∨ a = 20044 ∨ a = 20045 ∨ a = 20046 ∨ a = 20047 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target20032]
    exact ⟨move20032, price3882⟩
  · unfold CheckedAddress
    rw [target20033]
    exact ⟨move20033, price3918⟩
  · unfold CheckedAddress
    rw [target20034]
    exact ⟨move20034, price3882⟩
  · unfold CheckedAddress
    rw [target20035]
    exact ⟨move20035, price3918⟩
  · unfold CheckedAddress
    rw [target20036]
    exact ⟨move20036, price3855⟩
  · unfold CheckedAddress
    rw [target20037]
    exact ⟨move20037, price3897⟩
  · unfold CheckedAddress
    rw [target20038]
    exact ⟨move20038, price3882⟩
  · unfold CheckedAddress
    rw [target20039]
    exact ⟨move20039, price3918⟩
  · unfold CheckedAddress
    rw [target20040]
    exact ⟨move20040, price3882⟩
  · unfold CheckedAddress
    rw [target20041]
    exact ⟨move20041, price3918⟩
  · unfold CheckedAddress
    rw [target20042]
    exact ⟨move20042, price3855⟩
  · unfold CheckedAddress
    rw [target20043]
    exact ⟨move20043, price3897⟩
  · unfold CheckedAddress
    rw [target20044]
    exact ⟨move20044, price3885⟩
  · unfold CheckedAddress
    rw [target20045]
    exact ⟨move20045, price3921⟩
  · unfold CheckedAddress
    rw [target20046]
    exact ⟨move20046, price3885⟩
  · unfold CheckedAddress
    rw [target20047]
    exact ⟨move20047, price3921⟩

end Levine.RankThreeLowCharts.Chart47
