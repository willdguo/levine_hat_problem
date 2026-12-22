import Levine.RankThreeLowCharts.Chart41SharedShards.Input
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart41
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move18995 : moveTest 18995 = true := by kernel_check_true
private theorem target18995 : target (flat 18995) = 3261 := of_decide_eq_true (by kernel_check_true)

private theorem move18996 : moveTest 18996 = true := by kernel_check_true
private theorem target18996 : target (flat 18996) = 3273 := of_decide_eq_true (by kernel_check_true)

private theorem move18997 : moveTest 18997 = true := by kernel_check_true
private theorem target18997 : target (flat 18997) = 3265 := of_decide_eq_true (by kernel_check_true)

private theorem move18998 : moveTest 18998 = true := by kernel_check_true
private theorem target18998 : target (flat 18998) = 3269 := of_decide_eq_true (by kernel_check_true)

private theorem move18999 : moveTest 18999 = true := by kernel_check_true
private theorem target18999 : target (flat 18999) = 3269 := of_decide_eq_true (by kernel_check_true)

private theorem move19000 : moveTest 19000 = true := by kernel_check_true
private theorem target19000 : target (flat 19000) = 3259 := of_decide_eq_true (by kernel_check_true)

private theorem move19001 : moveTest 19001 = true := by kernel_check_true
private theorem target19001 : target (flat 19001) = 3268 := of_decide_eq_true (by kernel_check_true)

private theorem move19002 : moveTest 19002 = true := by kernel_check_true
private theorem target19002 : target (flat 19002) = 3268 := of_decide_eq_true (by kernel_check_true)


theorem moves16 (a : ℕ) (lo : 18995 ≤ a) (hi : a < 19003) :
    CheckedAddress a := by
  have choice : a = 18995 ∨ a = 18996 ∨ a = 18997 ∨ a = 18998 ∨ a = 18999 ∨ a = 19000 ∨ a = 19001 ∨ a = 19002 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target18995]
    exact ⟨move18995, price3261⟩
  · unfold CheckedAddress
    rw [target18996]
    exact ⟨move18996, price3273⟩
  · unfold CheckedAddress
    rw [target18997]
    exact ⟨move18997, price3265⟩
  · unfold CheckedAddress
    rw [target18998]
    exact ⟨move18998, price3269⟩
  · unfold CheckedAddress
    rw [target18999]
    exact ⟨move18999, price3269⟩
  · unfold CheckedAddress
    rw [target19000]
    exact ⟨move19000, price3259⟩
  · unfold CheckedAddress
    rw [target19001]
    exact ⟨move19001, price3268⟩
  · unfold CheckedAddress
    rw [target19002]
    exact ⟨move19002, price3268⟩

end Levine.RankThreeLowCharts.Chart41
