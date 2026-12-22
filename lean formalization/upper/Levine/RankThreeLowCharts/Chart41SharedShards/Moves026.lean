import Levine.RankThreeLowCharts.Chart41SharedShards.Input
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart41
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move19075 : moveTest 19075 = true := by kernel_check_true
private theorem target19075 : target (flat 19075) = 3260 := of_decide_eq_true (by kernel_check_true)

private theorem move19076 : moveTest 19076 = true := by kernel_check_true
private theorem target19076 : target (flat 19076) = 3271 := of_decide_eq_true (by kernel_check_true)

private theorem move19077 : moveTest 19077 = true := by kernel_check_true
private theorem target19077 : target (flat 19077) = 3270 := of_decide_eq_true (by kernel_check_true)

private theorem move19078 : moveTest 19078 = true := by kernel_check_true
private theorem target19078 : target (flat 19078) = 3266 := of_decide_eq_true (by kernel_check_true)

private theorem move19079 : moveTest 19079 = true := by kernel_check_true
private theorem target19079 : target (flat 19079) = 3266 := of_decide_eq_true (by kernel_check_true)

private theorem move19080 : moveTest 19080 = true := by kernel_check_true
private theorem target19080 : target (flat 19080) = 3262 := of_decide_eq_true (by kernel_check_true)

private theorem move19081 : moveTest 19081 = true := by kernel_check_true
private theorem target19081 : target (flat 19081) = 3272 := of_decide_eq_true (by kernel_check_true)

private theorem move19082 : moveTest 19082 = true := by kernel_check_true
private theorem target19082 : target (flat 19082) = 3272 := of_decide_eq_true (by kernel_check_true)

theorem moves26 (a : ℕ) (lo : 19075 ≤ a) (hi : a < 19083) :
    CheckedAddress a := by
  have choice : a = 19075 ∨ a = 19076 ∨ a = 19077 ∨ a = 19078 ∨ a = 19079 ∨ a = 19080 ∨ a = 19081 ∨ a = 19082 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target19075]
    exact ⟨move19075, price3260⟩
  · unfold CheckedAddress
    rw [target19076]
    exact ⟨move19076, price3271⟩
  · unfold CheckedAddress
    rw [target19077]
    exact ⟨move19077, price3270⟩
  · unfold CheckedAddress
    rw [target19078]
    exact ⟨move19078, price3266⟩
  · unfold CheckedAddress
    rw [target19079]
    exact ⟨move19079, price3266⟩
  · unfold CheckedAddress
    rw [target19080]
    exact ⟨move19080, price3262⟩
  · unfold CheckedAddress
    rw [target19081]
    exact ⟨move19081, price3272⟩
  · unfold CheckedAddress
    rw [target19082]
    exact ⟨move19082, price3272⟩

end Levine.RankThreeLowCharts.Chart41
