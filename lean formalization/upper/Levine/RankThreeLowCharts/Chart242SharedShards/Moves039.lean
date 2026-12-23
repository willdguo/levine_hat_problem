import Levine.RankThreeLowCharts.Chart242SharedShards.Input
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart242
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move49997 : moveTest 49997 = true := by kernel_check_true
private theorem target49997 : target (flat 49997) = 17100 := of_decide_eq_true (by kernel_check_true)

private theorem move49998 : moveTest 49998 = true := by kernel_check_true
private theorem target49998 : target (flat 49998) = 17096 := of_decide_eq_true (by kernel_check_true)

private theorem move49999 : moveTest 49999 = true := by kernel_check_true
private theorem target49999 : target (flat 49999) = 17100 := of_decide_eq_true (by kernel_check_true)

private theorem move50000 : moveTest 50000 = true := by kernel_check_true
private theorem target50000 : target (flat 50000) = 17101 := of_decide_eq_true (by kernel_check_true)

private theorem move50001 : moveTest 50001 = true := by kernel_check_true
private theorem target50001 : target (flat 50001) = 17092 := of_decide_eq_true (by kernel_check_true)

private theorem move50002 : moveTest 50002 = true := by kernel_check_true
private theorem target50002 : target (flat 50002) = 17103 := of_decide_eq_true (by kernel_check_true)

private theorem move50003 : moveTest 50003 = true := by kernel_check_true
private theorem target50003 : target (flat 50003) = 17099 := of_decide_eq_true (by kernel_check_true)

private theorem move50004 : moveTest 50004 = true := by kernel_check_true
private theorem target50004 : target (flat 50004) = 17096 := of_decide_eq_true (by kernel_check_true)

theorem moves39 (a : ℕ) (lo : 49997 ≤ a) (hi : a < 50005) :
    CheckedAddress a := by
  have choice : a = 49997 ∨ a = 49998 ∨ a = 49999 ∨ a = 50000 ∨ a = 50001 ∨ a = 50002 ∨ a = 50003 ∨ a = 50004 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target49997]
    exact ⟨move49997, price17100⟩
  · unfold CheckedAddress
    rw [target49998]
    exact ⟨move49998, price17096⟩
  · unfold CheckedAddress
    rw [target49999]
    exact ⟨move49999, price17100⟩
  · unfold CheckedAddress
    rw [target50000]
    exact ⟨move50000, price17101⟩
  · unfold CheckedAddress
    rw [target50001]
    exact ⟨move50001, price17092⟩
  · unfold CheckedAddress
    rw [target50002]
    exact ⟨move50002, price17103⟩
  · unfold CheckedAddress
    rw [target50003]
    exact ⟨move50003, price17099⟩
  · unfold CheckedAddress
    rw [target50004]
    exact ⟨move50004, price17096⟩

end Levine.RankThreeLowCharts.Chart242
