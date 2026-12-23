import Levine.RankThreeLowCharts.Chart47SharedShards.Input
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart47
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move20112 : moveTest 20112 = true := by kernel_check_true
private theorem target20112 : target (flat 20112) = 3887 := of_decide_eq_true (by kernel_check_true)

private theorem move20113 : moveTest 20113 = true := by kernel_check_true
private theorem target20113 : target (flat 20113) = 3922 := of_decide_eq_true (by kernel_check_true)

private theorem move20114 : moveTest 20114 = true := by kernel_check_true
private theorem target20114 : target (flat 20114) = 3856 := of_decide_eq_true (by kernel_check_true)

private theorem move20115 : moveTest 20115 = true := by kernel_check_true
private theorem target20115 : target (flat 20115) = 3898 := of_decide_eq_true (by kernel_check_true)

private theorem move20116 : moveTest 20116 = true := by kernel_check_true
private theorem target20116 : target (flat 20116) = 3884 := of_decide_eq_true (by kernel_check_true)

private theorem move20117 : moveTest 20117 = true := by kernel_check_true
private theorem target20117 : target (flat 20117) = 3920 := of_decide_eq_true (by kernel_check_true)

private theorem move20118 : moveTest 20118 = true := by kernel_check_true
private theorem target20118 : target (flat 20118) = 3887 := of_decide_eq_true (by kernel_check_true)

private theorem move20119 : moveTest 20119 = true := by kernel_check_true
private theorem target20119 : target (flat 20119) = 3922 := of_decide_eq_true (by kernel_check_true)

private theorem move20120 : moveTest 20120 = true := by kernel_check_true
private theorem target20120 : target (flat 20120) = 3856 := of_decide_eq_true (by kernel_check_true)

private theorem move20121 : moveTest 20121 = true := by kernel_check_true
private theorem target20121 : target (flat 20121) = 3898 := of_decide_eq_true (by kernel_check_true)

private theorem move20122 : moveTest 20122 = true := by kernel_check_true
private theorem target20122 : target (flat 20122) = 3889 := of_decide_eq_true (by kernel_check_true)

private theorem move20123 : moveTest 20123 = true := by kernel_check_true
private theorem target20123 : target (flat 20123) = 3923 := of_decide_eq_true (by kernel_check_true)

private theorem move20124 : moveTest 20124 = true := by kernel_check_true
private theorem target20124 : target (flat 20124) = 3889 := of_decide_eq_true (by kernel_check_true)

private theorem move20125 : moveTest 20125 = true := by kernel_check_true
private theorem target20125 : target (flat 20125) = 3923 := of_decide_eq_true (by kernel_check_true)

private theorem move20126 : moveTest 20126 = true := by kernel_check_true
private theorem target20126 : target (flat 20126) = 3888 := of_decide_eq_true (by kernel_check_true)

private theorem move20127 : moveTest 20127 = true := by kernel_check_true
private theorem target20127 : target (flat 20127) = 3888 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 20112 ≤ a) (hi : a < 20128) :
    CheckedAddress a := by
  have choice : a = 20112 ∨ a = 20113 ∨ a = 20114 ∨ a = 20115 ∨ a = 20116 ∨ a = 20117 ∨ a = 20118 ∨ a = 20119 ∨ a = 20120 ∨ a = 20121 ∨ a = 20122 ∨ a = 20123 ∨ a = 20124 ∨ a = 20125 ∨ a = 20126 ∨ a = 20127 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target20112]
    exact ⟨move20112, price3887⟩
  · unfold CheckedAddress
    rw [target20113]
    exact ⟨move20113, price3922⟩
  · unfold CheckedAddress
    rw [target20114]
    exact ⟨move20114, price3856⟩
  · unfold CheckedAddress
    rw [target20115]
    exact ⟨move20115, price3898⟩
  · unfold CheckedAddress
    rw [target20116]
    exact ⟨move20116, price3884⟩
  · unfold CheckedAddress
    rw [target20117]
    exact ⟨move20117, price3920⟩
  · unfold CheckedAddress
    rw [target20118]
    exact ⟨move20118, price3887⟩
  · unfold CheckedAddress
    rw [target20119]
    exact ⟨move20119, price3922⟩
  · unfold CheckedAddress
    rw [target20120]
    exact ⟨move20120, price3856⟩
  · unfold CheckedAddress
    rw [target20121]
    exact ⟨move20121, price3898⟩
  · unfold CheckedAddress
    rw [target20122]
    exact ⟨move20122, price3889⟩
  · unfold CheckedAddress
    rw [target20123]
    exact ⟨move20123, price3923⟩
  · unfold CheckedAddress
    rw [target20124]
    exact ⟨move20124, price3889⟩
  · unfold CheckedAddress
    rw [target20125]
    exact ⟨move20125, price3923⟩
  · unfold CheckedAddress
    rw [target20126]
    exact ⟨move20126, price3888⟩
  · unfold CheckedAddress
    rw [target20127]
    exact ⟨move20127, price3888⟩

end Levine.RankThreeLowCharts.Chart47
