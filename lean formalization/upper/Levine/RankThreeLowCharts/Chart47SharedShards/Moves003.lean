import Levine.RankThreeLowCharts.Chart47SharedShards.Input
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart47
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move20064 : moveTest 20064 = true := by kernel_check_true
private theorem target20064 : target (flat 20064) = 3860 := of_decide_eq_true (by kernel_check_true)

private theorem move20065 : moveTest 20065 = true := by kernel_check_true
private theorem target20065 : target (flat 20065) = 3901 := of_decide_eq_true (by kernel_check_true)

private theorem move20066 : moveTest 20066 = true := by kernel_check_true
private theorem target20066 : target (flat 20066) = 3870 := of_decide_eq_true (by kernel_check_true)

private theorem move20067 : moveTest 20067 = true := by kernel_check_true
private theorem target20067 : target (flat 20067) = 3907 := of_decide_eq_true (by kernel_check_true)

private theorem move20068 : moveTest 20068 = true := by kernel_check_true
private theorem target20068 : target (flat 20068) = 3849 := of_decide_eq_true (by kernel_check_true)

private theorem move20069 : moveTest 20069 = true := by kernel_check_true
private theorem target20069 : target (flat 20069) = 3891 := of_decide_eq_true (by kernel_check_true)

private theorem move20070 : moveTest 20070 = true := by kernel_check_true
private theorem target20070 : target (flat 20070) = 3872 := of_decide_eq_true (by kernel_check_true)

private theorem move20071 : moveTest 20071 = true := by kernel_check_true
private theorem target20071 : target (flat 20071) = 3909 := of_decide_eq_true (by kernel_check_true)

private theorem move20072 : moveTest 20072 = true := by kernel_check_true
private theorem target20072 : target (flat 20072) = 3880 := of_decide_eq_true (by kernel_check_true)

private theorem move20073 : moveTest 20073 = true := by kernel_check_true
private theorem target20073 : target (flat 20073) = 3917 := of_decide_eq_true (by kernel_check_true)

private theorem move20074 : moveTest 20074 = true := by kernel_check_true
private theorem target20074 : target (flat 20074) = 3852 := of_decide_eq_true (by kernel_check_true)

private theorem move20075 : moveTest 20075 = true := by kernel_check_true
private theorem target20075 : target (flat 20075) = 3894 := of_decide_eq_true (by kernel_check_true)

private theorem move20076 : moveTest 20076 = true := by kernel_check_true
private theorem target20076 : target (flat 20076) = 3878 := of_decide_eq_true (by kernel_check_true)

private theorem move20077 : moveTest 20077 = true := by kernel_check_true
private theorem target20077 : target (flat 20077) = 3915 := of_decide_eq_true (by kernel_check_true)

private theorem move20078 : moveTest 20078 = true := by kernel_check_true
private theorem target20078 : target (flat 20078) = 3867 := of_decide_eq_true (by kernel_check_true)

private theorem move20079 : moveTest 20079 = true := by kernel_check_true
private theorem target20079 : target (flat 20079) = 3905 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 20064 ≤ a) (hi : a < 20080) :
    CheckedAddress a := by
  have choice : a = 20064 ∨ a = 20065 ∨ a = 20066 ∨ a = 20067 ∨ a = 20068 ∨ a = 20069 ∨ a = 20070 ∨ a = 20071 ∨ a = 20072 ∨ a = 20073 ∨ a = 20074 ∨ a = 20075 ∨ a = 20076 ∨ a = 20077 ∨ a = 20078 ∨ a = 20079 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target20064]
    exact ⟨move20064, price3860⟩
  · unfold CheckedAddress
    rw [target20065]
    exact ⟨move20065, price3901⟩
  · unfold CheckedAddress
    rw [target20066]
    exact ⟨move20066, price3870⟩
  · unfold CheckedAddress
    rw [target20067]
    exact ⟨move20067, price3907⟩
  · unfold CheckedAddress
    rw [target20068]
    exact ⟨move20068, price3849⟩
  · unfold CheckedAddress
    rw [target20069]
    exact ⟨move20069, price3891⟩
  · unfold CheckedAddress
    rw [target20070]
    exact ⟨move20070, price3872⟩
  · unfold CheckedAddress
    rw [target20071]
    exact ⟨move20071, price3909⟩
  · unfold CheckedAddress
    rw [target20072]
    exact ⟨move20072, price3880⟩
  · unfold CheckedAddress
    rw [target20073]
    exact ⟨move20073, price3917⟩
  · unfold CheckedAddress
    rw [target20074]
    exact ⟨move20074, price3852⟩
  · unfold CheckedAddress
    rw [target20075]
    exact ⟨move20075, price3894⟩
  · unfold CheckedAddress
    rw [target20076]
    exact ⟨move20076, price3878⟩
  · unfold CheckedAddress
    rw [target20077]
    exact ⟨move20077, price3915⟩
  · unfold CheckedAddress
    rw [target20078]
    exact ⟨move20078, price3867⟩
  · unfold CheckedAddress
    rw [target20079]
    exact ⟨move20079, price3905⟩

end Levine.RankThreeLowCharts.Chart47
