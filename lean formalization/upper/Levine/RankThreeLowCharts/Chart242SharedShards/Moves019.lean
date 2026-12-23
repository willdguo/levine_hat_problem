import Levine.RankThreeLowCharts.Chart242SharedShards.Input
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart242
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move49837 : moveTest 49837 = true := by kernel_check_true
private theorem target49837 : target (flat 49837) = 17097 := of_decide_eq_true (by kernel_check_true)

private theorem move49838 : moveTest 49838 = true := by kernel_check_true
private theorem target49838 : target (flat 49838) = 17089 := of_decide_eq_true (by kernel_check_true)

private theorem move49839 : moveTest 49839 = true := by kernel_check_true
private theorem target49839 : target (flat 49839) = 17090 := of_decide_eq_true (by kernel_check_true)

private theorem move49840 : moveTest 49840 = true := by kernel_check_true
private theorem target49840 : target (flat 49840) = 17095 := of_decide_eq_true (by kernel_check_true)

private theorem move49841 : moveTest 49841 = true := by kernel_check_true
private theorem target49841 : target (flat 49841) = 17086 := of_decide_eq_true (by kernel_check_true)

private theorem move49842 : moveTest 49842 = true := by kernel_check_true
private theorem target49842 : target (flat 49842) = 17095 := of_decide_eq_true (by kernel_check_true)

private theorem move49843 : moveTest 49843 = true := by kernel_check_true
private theorem target49843 : target (flat 49843) = 17090 := of_decide_eq_true (by kernel_check_true)

private theorem move49844 : moveTest 49844 = true := by kernel_check_true
private theorem target49844 : target (flat 49844) = 17086 := of_decide_eq_true (by kernel_check_true)

theorem moves19 (a : ℕ) (lo : 49837 ≤ a) (hi : a < 49845) :
    CheckedAddress a := by
  have choice : a = 49837 ∨ a = 49838 ∨ a = 49839 ∨ a = 49840 ∨ a = 49841 ∨ a = 49842 ∨ a = 49843 ∨ a = 49844 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target49837]
    exact ⟨move49837, price17097⟩
  · unfold CheckedAddress
    rw [target49838]
    exact ⟨move49838, price17089⟩
  · unfold CheckedAddress
    rw [target49839]
    exact ⟨move49839, price17090⟩
  · unfold CheckedAddress
    rw [target49840]
    exact ⟨move49840, price17095⟩
  · unfold CheckedAddress
    rw [target49841]
    exact ⟨move49841, price17086⟩
  · unfold CheckedAddress
    rw [target49842]
    exact ⟨move49842, price17095⟩
  · unfold CheckedAddress
    rw [target49843]
    exact ⟨move49843, price17090⟩
  · unfold CheckedAddress
    rw [target49844]
    exact ⟨move49844, price17086⟩

end Levine.RankThreeLowCharts.Chart242
