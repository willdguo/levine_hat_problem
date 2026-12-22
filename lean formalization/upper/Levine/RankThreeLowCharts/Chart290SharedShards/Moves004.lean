import Levine.RankThreeLowCharts.Chart290SharedShards.Input
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart290
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move58241 : moveTest 58241 = true := by kernel_check_true
private theorem target58241 : target (flat 58241) = 19162 := of_decide_eq_true (by kernel_check_true)

private theorem move58242 : moveTest 58242 = true := by kernel_check_true
private theorem target58242 : target (flat 58242) = 19144 := of_decide_eq_true (by kernel_check_true)

private theorem move58243 : moveTest 58243 = true := by kernel_check_true
private theorem target58243 : target (flat 58243) = 19159 := of_decide_eq_true (by kernel_check_true)

private theorem move58244 : moveTest 58244 = true := by kernel_check_true
private theorem target58244 : target (flat 58244) = 19159 := of_decide_eq_true (by kernel_check_true)

private theorem move58245 : moveTest 58245 = true := by kernel_check_true
private theorem target58245 : target (flat 58245) = 19146 := of_decide_eq_true (by kernel_check_true)

private theorem move58246 : moveTest 58246 = true := by kernel_check_true
private theorem target58246 : target (flat 58246) = 19150 := of_decide_eq_true (by kernel_check_true)

private theorem move58247 : moveTest 58247 = true := by kernel_check_true
private theorem target58247 : target (flat 58247) = 19150 := of_decide_eq_true (by kernel_check_true)

private theorem move58248 : moveTest 58248 = true := by kernel_check_true
private theorem target58248 : target (flat 58248) = 19154 := of_decide_eq_true (by kernel_check_true)


theorem moves4 (a : ℕ) (lo : 58241 ≤ a) (hi : a < 58249) :
    CheckedAddress a := by
  have choice : a = 58241 ∨ a = 58242 ∨ a = 58243 ∨ a = 58244 ∨ a = 58245 ∨ a = 58246 ∨ a = 58247 ∨ a = 58248 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target58241]
    exact ⟨move58241, price19162⟩
  · unfold CheckedAddress
    rw [target58242]
    exact ⟨move58242, price19144⟩
  · unfold CheckedAddress
    rw [target58243]
    exact ⟨move58243, price19159⟩
  · unfold CheckedAddress
    rw [target58244]
    exact ⟨move58244, price19159⟩
  · unfold CheckedAddress
    rw [target58245]
    exact ⟨move58245, price19146⟩
  · unfold CheckedAddress
    rw [target58246]
    exact ⟨move58246, price19150⟩
  · unfold CheckedAddress
    rw [target58247]
    exact ⟨move58247, price19150⟩
  · unfold CheckedAddress
    rw [target58248]
    exact ⟨move58248, price19154⟩

end Levine.RankThreeLowCharts.Chart290
