import Levine.RankThreeLowCharts.Chart377SharedShards.Input
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart377
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move66238 : moveTest 66238 = true := by kernel_check_true
private theorem target66238 : target (flat 66238) = 23232 := of_decide_eq_true (by kernel_check_true)

private theorem move66239 : moveTest 66239 = true := by kernel_check_true
private theorem target66239 : target (flat 66239) = 23171 := of_decide_eq_true (by kernel_check_true)

private theorem move66240 : moveTest 66240 = true := by kernel_check_true
private theorem target66240 : target (flat 66240) = 23199 := of_decide_eq_true (by kernel_check_true)

private theorem move66241 : moveTest 66241 = true := by kernel_check_true
private theorem target66241 : target (flat 66241) = 23221 := of_decide_eq_true (by kernel_check_true)

private theorem move66242 : moveTest 66242 = true := by kernel_check_true
private theorem target66242 : target (flat 66242) = 23136 := of_decide_eq_true (by kernel_check_true)

private theorem move66243 : moveTest 66243 = true := by kernel_check_true
private theorem target66243 : target (flat 66243) = 23173 := of_decide_eq_true (by kernel_check_true)

private theorem move66244 : moveTest 66244 = true := by kernel_check_true
private theorem target66244 : target (flat 66244) = 23201 := of_decide_eq_true (by kernel_check_true)

private theorem move66245 : moveTest 66245 = true := by kernel_check_true
private theorem target66245 : target (flat 66245) = 23223 := of_decide_eq_true (by kernel_check_true)

private theorem move66246 : moveTest 66246 = true := by kernel_check_true
private theorem target66246 : target (flat 66246) = 23182 := of_decide_eq_true (by kernel_check_true)

private theorem move66247 : moveTest 66247 = true := by kernel_check_true
private theorem target66247 : target (flat 66247) = 23135 := of_decide_eq_true (by kernel_check_true)

private theorem move66248 : moveTest 66248 = true := by kernel_check_true
private theorem target66248 : target (flat 66248) = 23170 := of_decide_eq_true (by kernel_check_true)

private theorem move66249 : moveTest 66249 = true := by kernel_check_true
private theorem target66249 : target (flat 66249) = 23198 := of_decide_eq_true (by kernel_check_true)

private theorem move66250 : moveTest 66250 = true := by kernel_check_true
private theorem target66250 : target (flat 66250) = 23220 := of_decide_eq_true (by kernel_check_true)

private theorem move66251 : moveTest 66251 = true := by kernel_check_true
private theorem target66251 : target (flat 66251) = 23181 := of_decide_eq_true (by kernel_check_true)

private theorem move66252 : moveTest 66252 = true := by kernel_check_true
private theorem target66252 : target (flat 66252) = 23159 := of_decide_eq_true (by kernel_check_true)

private theorem move66253 : moveTest 66253 = true := by kernel_check_true
private theorem target66253 : target (flat 66253) = 23188 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 66238 ≤ a) (hi : a < 66254) :
    CheckedAddress a := by
  have choice : a = 66238 ∨ a = 66239 ∨ a = 66240 ∨ a = 66241 ∨ a = 66242 ∨ a = 66243 ∨ a = 66244 ∨ a = 66245 ∨ a = 66246 ∨ a = 66247 ∨ a = 66248 ∨ a = 66249 ∨ a = 66250 ∨ a = 66251 ∨ a = 66252 ∨ a = 66253 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target66238]
    exact ⟨move66238, price23232⟩
  · unfold CheckedAddress
    rw [target66239]
    exact ⟨move66239, price23171⟩
  · unfold CheckedAddress
    rw [target66240]
    exact ⟨move66240, price23199⟩
  · unfold CheckedAddress
    rw [target66241]
    exact ⟨move66241, price23221⟩
  · unfold CheckedAddress
    rw [target66242]
    exact ⟨move66242, price23136⟩
  · unfold CheckedAddress
    rw [target66243]
    exact ⟨move66243, price23173⟩
  · unfold CheckedAddress
    rw [target66244]
    exact ⟨move66244, price23201⟩
  · unfold CheckedAddress
    rw [target66245]
    exact ⟨move66245, price23223⟩
  · unfold CheckedAddress
    rw [target66246]
    exact ⟨move66246, price23182⟩
  · unfold CheckedAddress
    rw [target66247]
    exact ⟨move66247, price23135⟩
  · unfold CheckedAddress
    rw [target66248]
    exact ⟨move66248, price23170⟩
  · unfold CheckedAddress
    rw [target66249]
    exact ⟨move66249, price23198⟩
  · unfold CheckedAddress
    rw [target66250]
    exact ⟨move66250, price23220⟩
  · unfold CheckedAddress
    rw [target66251]
    exact ⟨move66251, price23181⟩
  · unfold CheckedAddress
    rw [target66252]
    exact ⟨move66252, price23159⟩
  · unfold CheckedAddress
    rw [target66253]
    exact ⟨move66253, price23188⟩

end Levine.RankThreeLowCharts.Chart377
