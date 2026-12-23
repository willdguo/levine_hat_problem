import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106791 : moveTest 106791 = true := by kernel_check_true
private theorem target106791 : target (flat 106791) = 45346 := of_decide_eq_true (by kernel_check_true)

private theorem move106792 : moveTest 106792 = true := by kernel_check_true
private theorem target106792 : target (flat 106792) = 45339 := of_decide_eq_true (by kernel_check_true)

private theorem move106793 : moveTest 106793 = true := by kernel_check_true
private theorem target106793 : target (flat 106793) = 45330 := of_decide_eq_true (by kernel_check_true)

private theorem move106794 : moveTest 106794 = true := by kernel_check_true
private theorem target106794 : target (flat 106794) = 45332 := of_decide_eq_true (by kernel_check_true)

private theorem move106795 : moveTest 106795 = true := by kernel_check_true
private theorem target106795 : target (flat 106795) = 45356 := of_decide_eq_true (by kernel_check_true)

private theorem move106796 : moveTest 106796 = true := by kernel_check_true
private theorem target106796 : target (flat 106796) = 45351 := of_decide_eq_true (by kernel_check_true)

private theorem move106797 : moveTest 106797 = true := by kernel_check_true
private theorem target106797 : target (flat 106797) = 45333 := of_decide_eq_true (by kernel_check_true)

private theorem move106798 : moveTest 106798 = true := by kernel_check_true
private theorem target106798 : target (flat 106798) = 45331 := of_decide_eq_true (by kernel_check_true)

theorem moves23 (a : ℕ) (lo : 106791 ≤ a) (hi : a < 106799) :
    CheckedAddress a := by
  have choice : a = 106791 ∨ a = 106792 ∨ a = 106793 ∨ a = 106794 ∨ a = 106795 ∨ a = 106796 ∨ a = 106797 ∨ a = 106798 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106791]
    exact ⟨move106791, price45346⟩
  · unfold CheckedAddress
    rw [target106792]
    exact ⟨move106792, price45339⟩
  · unfold CheckedAddress
    rw [target106793]
    exact ⟨move106793, price45330⟩
  · unfold CheckedAddress
    rw [target106794]
    exact ⟨move106794, price45332⟩
  · unfold CheckedAddress
    rw [target106795]
    exact ⟨move106795, price45356⟩
  · unfold CheckedAddress
    rw [target106796]
    exact ⟨move106796, price45351⟩
  · unfold CheckedAddress
    rw [target106797]
    exact ⟨move106797, price45333⟩
  · unfold CheckedAddress
    rw [target106798]
    exact ⟨move106798, price45331⟩

end Levine.RankThreeLowCharts.Chart1037
