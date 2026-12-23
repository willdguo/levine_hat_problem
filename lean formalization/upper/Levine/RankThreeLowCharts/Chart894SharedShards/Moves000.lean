import Levine.RankThreeLowCharts.Chart894SharedShards.Input
import Levine.RankThreeLowCharts.Chart894SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart894SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart894SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart894SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart894SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart894SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart894SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart894
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move100525 : moveTest 100525 = true := by kernel_check_true
private theorem target100525 : target (flat 100525) = 43150 := of_decide_eq_true (by kernel_check_true)

private theorem move100526 : moveTest 100526 = true := by kernel_check_true
private theorem target100526 : target (flat 100526) = 43123 := of_decide_eq_true (by kernel_check_true)

private theorem move100527 : moveTest 100527 = true := by kernel_check_true
private theorem target100527 : target (flat 100527) = 43149 := of_decide_eq_true (by kernel_check_true)

private theorem move100528 : moveTest 100528 = true := by kernel_check_true
private theorem target100528 : target (flat 100528) = 43122 := of_decide_eq_true (by kernel_check_true)

private theorem move100529 : moveTest 100529 = true := by kernel_check_true
private theorem target100529 : target (flat 100529) = 43161 := of_decide_eq_true (by kernel_check_true)

private theorem move100530 : moveTest 100530 = true := by kernel_check_true
private theorem target100530 : target (flat 100530) = 43160 := of_decide_eq_true (by kernel_check_true)

private theorem move100531 : moveTest 100531 = true := by kernel_check_true
private theorem target100531 : target (flat 100531) = 43151 := of_decide_eq_true (by kernel_check_true)

private theorem move100532 : moveTest 100532 = true := by kernel_check_true
private theorem target100532 : target (flat 100532) = 43168 := of_decide_eq_true (by kernel_check_true)

private theorem move100533 : moveTest 100533 = true := by kernel_check_true
private theorem target100533 : target (flat 100533) = 43125 := of_decide_eq_true (by kernel_check_true)

private theorem move100534 : moveTest 100534 = true := by kernel_check_true
private theorem target100534 : target (flat 100534) = 43124 := of_decide_eq_true (by kernel_check_true)

private theorem move100535 : moveTest 100535 = true := by kernel_check_true
private theorem target100535 : target (flat 100535) = 43162 := of_decide_eq_true (by kernel_check_true)

private theorem move100536 : moveTest 100536 = true := by kernel_check_true
private theorem target100536 : target (flat 100536) = 43131 := of_decide_eq_true (by kernel_check_true)

private theorem move100537 : moveTest 100537 = true := by kernel_check_true
private theorem target100537 : target (flat 100537) = 43167 := of_decide_eq_true (by kernel_check_true)

private theorem move100538 : moveTest 100538 = true := by kernel_check_true
private theorem target100538 : target (flat 100538) = 43130 := of_decide_eq_true (by kernel_check_true)

private theorem move100539 : moveTest 100539 = true := by kernel_check_true
private theorem target100539 : target (flat 100539) = 43171 := of_decide_eq_true (by kernel_check_true)

private theorem move100540 : moveTest 100540 = true := by kernel_check_true
private theorem target100540 : target (flat 100540) = 43148 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 100525 ≤ a) (hi : a < 100541) :
    CheckedAddress a := by
  have choice : a = 100525 ∨ a = 100526 ∨ a = 100527 ∨ a = 100528 ∨ a = 100529 ∨ a = 100530 ∨ a = 100531 ∨ a = 100532 ∨ a = 100533 ∨ a = 100534 ∨ a = 100535 ∨ a = 100536 ∨ a = 100537 ∨ a = 100538 ∨ a = 100539 ∨ a = 100540 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target100525]
    exact ⟨move100525, price43150⟩
  · unfold CheckedAddress
    rw [target100526]
    exact ⟨move100526, price43123⟩
  · unfold CheckedAddress
    rw [target100527]
    exact ⟨move100527, price43149⟩
  · unfold CheckedAddress
    rw [target100528]
    exact ⟨move100528, price43122⟩
  · unfold CheckedAddress
    rw [target100529]
    exact ⟨move100529, price43161⟩
  · unfold CheckedAddress
    rw [target100530]
    exact ⟨move100530, price43160⟩
  · unfold CheckedAddress
    rw [target100531]
    exact ⟨move100531, price43151⟩
  · unfold CheckedAddress
    rw [target100532]
    exact ⟨move100532, price43168⟩
  · unfold CheckedAddress
    rw [target100533]
    exact ⟨move100533, price43125⟩
  · unfold CheckedAddress
    rw [target100534]
    exact ⟨move100534, price43124⟩
  · unfold CheckedAddress
    rw [target100535]
    exact ⟨move100535, price43162⟩
  · unfold CheckedAddress
    rw [target100536]
    exact ⟨move100536, price43131⟩
  · unfold CheckedAddress
    rw [target100537]
    exact ⟨move100537, price43167⟩
  · unfold CheckedAddress
    rw [target100538]
    exact ⟨move100538, price43130⟩
  · unfold CheckedAddress
    rw [target100539]
    exact ⟨move100539, price43171⟩
  · unfold CheckedAddress
    rw [target100540]
    exact ⟨move100540, price43148⟩

end Levine.RankThreeLowCharts.Chart894
