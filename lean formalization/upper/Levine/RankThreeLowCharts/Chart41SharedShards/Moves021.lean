import Levine.RankThreeLowCharts.Chart41SharedShards.Input
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart41
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move19035 : moveTest 19035 = true := by kernel_check_true
private theorem target19035 : target (flat 19035) = 3259 := of_decide_eq_true (by kernel_check_true)

private theorem move19036 : moveTest 19036 = true := by kernel_check_true
private theorem target19036 : target (flat 19036) = 3268 := of_decide_eq_true (by kernel_check_true)

private theorem move19037 : moveTest 19037 = true := by kernel_check_true
private theorem target19037 : target (flat 19037) = 3268 := of_decide_eq_true (by kernel_check_true)

private theorem move19038 : moveTest 19038 = true := by kernel_check_true
private theorem target19038 : target (flat 19038) = 3273 := of_decide_eq_true (by kernel_check_true)

private theorem move19039 : moveTest 19039 = true := by kernel_check_true
private theorem target19039 : target (flat 19039) = 3261 := of_decide_eq_true (by kernel_check_true)

private theorem move19040 : moveTest 19040 = true := by kernel_check_true
private theorem target19040 : target (flat 19040) = 3267 := of_decide_eq_true (by kernel_check_true)

private theorem move19041 : moveTest 19041 = true := by kernel_check_true
private theorem target19041 : target (flat 19041) = 3267 := of_decide_eq_true (by kernel_check_true)

private theorem move19042 : moveTest 19042 = true := by kernel_check_true
private theorem target19042 : target (flat 19042) = 3258 := of_decide_eq_true (by kernel_check_true)


theorem moves21 (a : ℕ) (lo : 19035 ≤ a) (hi : a < 19043) :
    CheckedAddress a := by
  have choice : a = 19035 ∨ a = 19036 ∨ a = 19037 ∨ a = 19038 ∨ a = 19039 ∨ a = 19040 ∨ a = 19041 ∨ a = 19042 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target19035]
    exact ⟨move19035, price3259⟩
  · unfold CheckedAddress
    rw [target19036]
    exact ⟨move19036, price3268⟩
  · unfold CheckedAddress
    rw [target19037]
    exact ⟨move19037, price3268⟩
  · unfold CheckedAddress
    rw [target19038]
    exact ⟨move19038, price3273⟩
  · unfold CheckedAddress
    rw [target19039]
    exact ⟨move19039, price3261⟩
  · unfold CheckedAddress
    rw [target19040]
    exact ⟨move19040, price3267⟩
  · unfold CheckedAddress
    rw [target19041]
    exact ⟨move19041, price3267⟩
  · unfold CheckedAddress
    rw [target19042]
    exact ⟨move19042, price3258⟩

end Levine.RankThreeLowCharts.Chart41
