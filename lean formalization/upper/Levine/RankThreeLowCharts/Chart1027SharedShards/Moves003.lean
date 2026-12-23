import Levine.RankThreeLowCharts.Chart1027SharedShards.Input
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart1027SharedShards.Prices020

namespace Levine.RankThreeLowCharts.Chart1027
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move104794 : moveTest 104794 = true := by kernel_check_true
private theorem target104794 : target (flat 104794) = 45118 := of_decide_eq_true (by kernel_check_true)

private theorem move104795 : moveTest 104795 = true := by kernel_check_true
private theorem target104795 : target (flat 104795) = 45128 := of_decide_eq_true (by kernel_check_true)

private theorem move104796 : moveTest 104796 = true := by kernel_check_true
private theorem target104796 : target (flat 104796) = 45117 := of_decide_eq_true (by kernel_check_true)

private theorem move104797 : moveTest 104797 = true := by kernel_check_true
private theorem target104797 : target (flat 104797) = 45150 := of_decide_eq_true (by kernel_check_true)

private theorem move104798 : moveTest 104798 = true := by kernel_check_true
private theorem target104798 : target (flat 104798) = 45157 := of_decide_eq_true (by kernel_check_true)

private theorem move104799 : moveTest 104799 = true := by kernel_check_true
private theorem target104799 : target (flat 104799) = 45144 := of_decide_eq_true (by kernel_check_true)

private theorem move104800 : moveTest 104800 = true := by kernel_check_true
private theorem target104800 : target (flat 104800) = 45125 := of_decide_eq_true (by kernel_check_true)

private theorem move104801 : moveTest 104801 = true := by kernel_check_true
private theorem target104801 : target (flat 104801) = 45116 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 104794 ≤ a) (hi : a < 104802) :
    CheckedAddress a := by
  have choice : a = 104794 ∨ a = 104795 ∨ a = 104796 ∨ a = 104797 ∨ a = 104798 ∨ a = 104799 ∨ a = 104800 ∨ a = 104801 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target104794]
    exact ⟨move104794, price45118⟩
  · unfold CheckedAddress
    rw [target104795]
    exact ⟨move104795, price45128⟩
  · unfold CheckedAddress
    rw [target104796]
    exact ⟨move104796, price45117⟩
  · unfold CheckedAddress
    rw [target104797]
    exact ⟨move104797, price45150⟩
  · unfold CheckedAddress
    rw [target104798]
    exact ⟨move104798, price45157⟩
  · unfold CheckedAddress
    rw [target104799]
    exact ⟨move104799, price45144⟩
  · unfold CheckedAddress
    rw [target104800]
    exact ⟨move104800, price45125⟩
  · unfold CheckedAddress
    rw [target104801]
    exact ⟨move104801, price45116⟩

end Levine.RankThreeLowCharts.Chart1027
