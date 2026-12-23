import Levine.RankThreeLowCharts.Chart1472SharedShards.Input
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart1472
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move114787 : moveTest 114787 = true := by kernel_check_true
private theorem target114787 : target (flat 114787) = 50165 := of_decide_eq_true (by kernel_check_true)

private theorem move114788 : moveTest 114788 = true := by kernel_check_true
private theorem target114788 : target (flat 114788) = 50172 := of_decide_eq_true (by kernel_check_true)

private theorem move114789 : moveTest 114789 = true := by kernel_check_true
private theorem target114789 : target (flat 114789) = 50187 := of_decide_eq_true (by kernel_check_true)

private theorem move114790 : moveTest 114790 = true := by kernel_check_true
private theorem target114790 : target (flat 114790) = 50172 := of_decide_eq_true (by kernel_check_true)

private theorem move114791 : moveTest 114791 = true := by kernel_check_true
private theorem target114791 : target (flat 114791) = 50165 := of_decide_eq_true (by kernel_check_true)

private theorem move114792 : moveTest 114792 = true := by kernel_check_true
private theorem target114792 : target (flat 114792) = 50187 := of_decide_eq_true (by kernel_check_true)

private theorem move114793 : moveTest 114793 = true := by kernel_check_true
private theorem target114793 : target (flat 114793) = 50159 := of_decide_eq_true (by kernel_check_true)

private theorem move114794 : moveTest 114794 = true := by kernel_check_true
private theorem target114794 : target (flat 114794) = 50157 := of_decide_eq_true (by kernel_check_true)

private theorem move114795 : moveTest 114795 = true := by kernel_check_true
private theorem target114795 : target (flat 114795) = 50206 := of_decide_eq_true (by kernel_check_true)

private theorem move114796 : moveTest 114796 = true := by kernel_check_true
private theorem target114796 : target (flat 114796) = 50207 := of_decide_eq_true (by kernel_check_true)

private theorem move114797 : moveTest 114797 = true := by kernel_check_true
private theorem target114797 : target (flat 114797) = 50163 := of_decide_eq_true (by kernel_check_true)

private theorem move114798 : moveTest 114798 = true := by kernel_check_true
private theorem target114798 : target (flat 114798) = 50161 := of_decide_eq_true (by kernel_check_true)

private theorem move114799 : moveTest 114799 = true := by kernel_check_true
private theorem target114799 : target (flat 114799) = 50202 := of_decide_eq_true (by kernel_check_true)

private theorem move114800 : moveTest 114800 = true := by kernel_check_true
private theorem target114800 : target (flat 114800) = 50199 := of_decide_eq_true (by kernel_check_true)

private theorem move114801 : moveTest 114801 = true := by kernel_check_true
private theorem target114801 : target (flat 114801) = 50149 := of_decide_eq_true (by kernel_check_true)

private theorem move114802 : moveTest 114802 = true := by kernel_check_true
private theorem target114802 : target (flat 114802) = 50151 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 114787 ≤ a) (hi : a < 114803) :
    CheckedAddress a := by
  have choice : a = 114787 ∨ a = 114788 ∨ a = 114789 ∨ a = 114790 ∨ a = 114791 ∨ a = 114792 ∨ a = 114793 ∨ a = 114794 ∨ a = 114795 ∨ a = 114796 ∨ a = 114797 ∨ a = 114798 ∨ a = 114799 ∨ a = 114800 ∨ a = 114801 ∨ a = 114802 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target114787]
    exact ⟨move114787, price50165⟩
  · unfold CheckedAddress
    rw [target114788]
    exact ⟨move114788, price50172⟩
  · unfold CheckedAddress
    rw [target114789]
    exact ⟨move114789, price50187⟩
  · unfold CheckedAddress
    rw [target114790]
    exact ⟨move114790, price50172⟩
  · unfold CheckedAddress
    rw [target114791]
    exact ⟨move114791, price50165⟩
  · unfold CheckedAddress
    rw [target114792]
    exact ⟨move114792, price50187⟩
  · unfold CheckedAddress
    rw [target114793]
    exact ⟨move114793, price50159⟩
  · unfold CheckedAddress
    rw [target114794]
    exact ⟨move114794, price50157⟩
  · unfold CheckedAddress
    rw [target114795]
    exact ⟨move114795, price50206⟩
  · unfold CheckedAddress
    rw [target114796]
    exact ⟨move114796, price50207⟩
  · unfold CheckedAddress
    rw [target114797]
    exact ⟨move114797, price50163⟩
  · unfold CheckedAddress
    rw [target114798]
    exact ⟨move114798, price50161⟩
  · unfold CheckedAddress
    rw [target114799]
    exact ⟨move114799, price50202⟩
  · unfold CheckedAddress
    rw [target114800]
    exact ⟨move114800, price50199⟩
  · unfold CheckedAddress
    rw [target114801]
    exact ⟨move114801, price50149⟩
  · unfold CheckedAddress
    rw [target114802]
    exact ⟨move114802, price50151⟩

end Levine.RankThreeLowCharts.Chart1472
