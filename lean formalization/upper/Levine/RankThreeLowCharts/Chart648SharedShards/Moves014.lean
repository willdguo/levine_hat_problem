import Levine.RankThreeLowCharts.Chart648SharedShards.Input
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart648
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89240 : moveTest 89240 = true := by kernel_check_true
private theorem target89240 : target (flat 89240) = 36400 := of_decide_eq_true (by kernel_check_true)

private theorem move89241 : moveTest 89241 = true := by kernel_check_true
private theorem target89241 : target (flat 89241) = 36406 := of_decide_eq_true (by kernel_check_true)

private theorem move89242 : moveTest 89242 = true := by kernel_check_true
private theorem target89242 : target (flat 89242) = 36411 := of_decide_eq_true (by kernel_check_true)

private theorem move89243 : moveTest 89243 = true := by kernel_check_true
private theorem target89243 : target (flat 89243) = 36394 := of_decide_eq_true (by kernel_check_true)

private theorem move89244 : moveTest 89244 = true := by kernel_check_true
private theorem target89244 : target (flat 89244) = 36388 := of_decide_eq_true (by kernel_check_true)

private theorem move89245 : moveTest 89245 = true := by kernel_check_true
private theorem target89245 : target (flat 89245) = 36414 := of_decide_eq_true (by kernel_check_true)

private theorem move89246 : moveTest 89246 = true := by kernel_check_true
private theorem target89246 : target (flat 89246) = 36407 := of_decide_eq_true (by kernel_check_true)

private theorem move89247 : moveTest 89247 = true := by kernel_check_true
private theorem target89247 : target (flat 89247) = 36395 := of_decide_eq_true (by kernel_check_true)

theorem moves14 (a : ℕ) (lo : 89240 ≤ a) (hi : a < 89248) :
    CheckedAddress a := by
  have choice : a = 89240 ∨ a = 89241 ∨ a = 89242 ∨ a = 89243 ∨ a = 89244 ∨ a = 89245 ∨ a = 89246 ∨ a = 89247 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89240]
    exact ⟨move89240, price36400⟩
  · unfold CheckedAddress
    rw [target89241]
    exact ⟨move89241, price36406⟩
  · unfold CheckedAddress
    rw [target89242]
    exact ⟨move89242, price36411⟩
  · unfold CheckedAddress
    rw [target89243]
    exact ⟨move89243, price36394⟩
  · unfold CheckedAddress
    rw [target89244]
    exact ⟨move89244, price36388⟩
  · unfold CheckedAddress
    rw [target89245]
    exact ⟨move89245, price36414⟩
  · unfold CheckedAddress
    rw [target89246]
    exact ⟨move89246, price36407⟩
  · unfold CheckedAddress
    rw [target89247]
    exact ⟨move89247, price36395⟩

end Levine.RankThreeLowCharts.Chart648
