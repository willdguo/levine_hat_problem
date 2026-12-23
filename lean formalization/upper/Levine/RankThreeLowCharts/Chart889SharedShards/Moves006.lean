import Levine.RankThreeLowCharts.Chart889SharedShards.Input
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices023

namespace Levine.RankThreeLowCharts.Chart889
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move100126 : moveTest 100126 = true := by kernel_check_true
private theorem target100126 : target (flat 100126) = 42683 := of_decide_eq_true (by kernel_check_true)

private theorem move100127 : moveTest 100127 = true := by kernel_check_true
private theorem target100127 : target (flat 100127) = 42708 := of_decide_eq_true (by kernel_check_true)

private theorem move100128 : moveTest 100128 = true := by kernel_check_true
private theorem target100128 : target (flat 100128) = 42714 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 100126 ≤ a) (hi : a < 100129) :
    CheckedAddress a := by
  have choice : a = 100126 ∨ a = 100127 ∨ a = 100128 := by omega
  rcases choice with rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target100126]
    exact ⟨move100126, price42683⟩
  · unfold CheckedAddress
    rw [target100127]
    exact ⟨move100127, price42708⟩
  · unfold CheckedAddress
    rw [target100128]
    exact ⟨move100128, price42714⟩

end Levine.RankThreeLowCharts.Chart889
