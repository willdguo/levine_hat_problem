import Levine.RankThreeLowCharts.Chart47SharedShards.Input
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart47
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move20080 : moveTest 20080 = true := by kernel_check_true
private theorem target20080 : target (flat 20080) = 3872 := of_decide_eq_true (by kernel_check_true)

private theorem move20081 : moveTest 20081 = true := by kernel_check_true
private theorem target20081 : target (flat 20081) = 3909 := of_decide_eq_true (by kernel_check_true)

private theorem move20082 : moveTest 20082 = true := by kernel_check_true
private theorem target20082 : target (flat 20082) = 3880 := of_decide_eq_true (by kernel_check_true)

private theorem move20083 : moveTest 20083 = true := by kernel_check_true
private theorem target20083 : target (flat 20083) = 3917 := of_decide_eq_true (by kernel_check_true)

private theorem move20084 : moveTest 20084 = true := by kernel_check_true
private theorem target20084 : target (flat 20084) = 3852 := of_decide_eq_true (by kernel_check_true)

private theorem move20085 : moveTest 20085 = true := by kernel_check_true
private theorem target20085 : target (flat 20085) = 3894 := of_decide_eq_true (by kernel_check_true)

private theorem move20086 : moveTest 20086 = true := by kernel_check_true
private theorem target20086 : target (flat 20086) = 3860 := of_decide_eq_true (by kernel_check_true)

private theorem move20087 : moveTest 20087 = true := by kernel_check_true
private theorem target20087 : target (flat 20087) = 3901 := of_decide_eq_true (by kernel_check_true)

private theorem move20088 : moveTest 20088 = true := by kernel_check_true
private theorem target20088 : target (flat 20088) = 3870 := of_decide_eq_true (by kernel_check_true)

private theorem move20089 : moveTest 20089 = true := by kernel_check_true
private theorem target20089 : target (flat 20089) = 3907 := of_decide_eq_true (by kernel_check_true)

private theorem move20090 : moveTest 20090 = true := by kernel_check_true
private theorem target20090 : target (flat 20090) = 3849 := of_decide_eq_true (by kernel_check_true)

private theorem move20091 : moveTest 20091 = true := by kernel_check_true
private theorem target20091 : target (flat 20091) = 3891 := of_decide_eq_true (by kernel_check_true)

private theorem move20092 : moveTest 20092 = true := by kernel_check_true
private theorem target20092 : target (flat 20092) = 3885 := of_decide_eq_true (by kernel_check_true)

private theorem move20093 : moveTest 20093 = true := by kernel_check_true
private theorem target20093 : target (flat 20093) = 3921 := of_decide_eq_true (by kernel_check_true)

private theorem move20094 : moveTest 20094 = true := by kernel_check_true
private theorem target20094 : target (flat 20094) = 3885 := of_decide_eq_true (by kernel_check_true)

private theorem move20095 : moveTest 20095 = true := by kernel_check_true
private theorem target20095 : target (flat 20095) = 3921 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 20080 ≤ a) (hi : a < 20096) :
    CheckedAddress a := by
  have choice : a = 20080 ∨ a = 20081 ∨ a = 20082 ∨ a = 20083 ∨ a = 20084 ∨ a = 20085 ∨ a = 20086 ∨ a = 20087 ∨ a = 20088 ∨ a = 20089 ∨ a = 20090 ∨ a = 20091 ∨ a = 20092 ∨ a = 20093 ∨ a = 20094 ∨ a = 20095 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target20080]
    exact ⟨move20080, price3872⟩
  · unfold CheckedAddress
    rw [target20081]
    exact ⟨move20081, price3909⟩
  · unfold CheckedAddress
    rw [target20082]
    exact ⟨move20082, price3880⟩
  · unfold CheckedAddress
    rw [target20083]
    exact ⟨move20083, price3917⟩
  · unfold CheckedAddress
    rw [target20084]
    exact ⟨move20084, price3852⟩
  · unfold CheckedAddress
    rw [target20085]
    exact ⟨move20085, price3894⟩
  · unfold CheckedAddress
    rw [target20086]
    exact ⟨move20086, price3860⟩
  · unfold CheckedAddress
    rw [target20087]
    exact ⟨move20087, price3901⟩
  · unfold CheckedAddress
    rw [target20088]
    exact ⟨move20088, price3870⟩
  · unfold CheckedAddress
    rw [target20089]
    exact ⟨move20089, price3907⟩
  · unfold CheckedAddress
    rw [target20090]
    exact ⟨move20090, price3849⟩
  · unfold CheckedAddress
    rw [target20091]
    exact ⟨move20091, price3891⟩
  · unfold CheckedAddress
    rw [target20092]
    exact ⟨move20092, price3885⟩
  · unfold CheckedAddress
    rw [target20093]
    exact ⟨move20093, price3921⟩
  · unfold CheckedAddress
    rw [target20094]
    exact ⟨move20094, price3885⟩
  · unfold CheckedAddress
    rw [target20095]
    exact ⟨move20095, price3921⟩

end Levine.RankThreeLowCharts.Chart47
