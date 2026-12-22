import Levine.RankThreeLowCharts.Chart290SharedShards.Input
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart290
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move58321 : moveTest 58321 = true := by kernel_check_true
private theorem target58321 : target (flat 58321) = 19144 := of_decide_eq_true (by kernel_check_true)

private theorem move58322 : moveTest 58322 = true := by kernel_check_true
private theorem target58322 : target (flat 58322) = 19159 := of_decide_eq_true (by kernel_check_true)

private theorem move58323 : moveTest 58323 = true := by kernel_check_true
private theorem target58323 : target (flat 58323) = 19159 := of_decide_eq_true (by kernel_check_true)

private theorem move58324 : moveTest 58324 = true := by kernel_check_true
private theorem target58324 : target (flat 58324) = 19162 := of_decide_eq_true (by kernel_check_true)

private theorem move58325 : moveTest 58325 = true := by kernel_check_true
private theorem target58325 : target (flat 58325) = 19163 := of_decide_eq_true (by kernel_check_true)

private theorem move58326 : moveTest 58326 = true := by kernel_check_true
private theorem target58326 : target (flat 58326) = 19145 := of_decide_eq_true (by kernel_check_true)

private theorem move58327 : moveTest 58327 = true := by kernel_check_true
private theorem target58327 : target (flat 58327) = 19153 := of_decide_eq_true (by kernel_check_true)

private theorem move58328 : moveTest 58328 = true := by kernel_check_true
private theorem target58328 : target (flat 58328) = 19153 := of_decide_eq_true (by kernel_check_true)


theorem moves14 (a : ℕ) (lo : 58321 ≤ a) (hi : a < 58329) :
    CheckedAddress a := by
  have choice : a = 58321 ∨ a = 58322 ∨ a = 58323 ∨ a = 58324 ∨ a = 58325 ∨ a = 58326 ∨ a = 58327 ∨ a = 58328 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target58321]
    exact ⟨move58321, price19144⟩
  · unfold CheckedAddress
    rw [target58322]
    exact ⟨move58322, price19159⟩
  · unfold CheckedAddress
    rw [target58323]
    exact ⟨move58323, price19159⟩
  · unfold CheckedAddress
    rw [target58324]
    exact ⟨move58324, price19162⟩
  · unfold CheckedAddress
    rw [target58325]
    exact ⟨move58325, price19163⟩
  · unfold CheckedAddress
    rw [target58326]
    exact ⟨move58326, price19145⟩
  · unfold CheckedAddress
    rw [target58327]
    exact ⟨move58327, price19153⟩
  · unfold CheckedAddress
    rw [target58328]
    exact ⟨move58328, price19153⟩

end Levine.RankThreeLowCharts.Chart290
