import Levine.RankThreeLowCharts.Chart481SharedShards.Input
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices022
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices024

namespace Levine.RankThreeLowCharts.Chart481
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move77241 : moveTest 77241 = true := by kernel_check_true
private theorem target77241 : target (flat 77241) = 29427 := of_decide_eq_true (by kernel_check_true)

private theorem move77242 : moveTest 77242 = true := by kernel_check_true
private theorem target77242 : target (flat 77242) = 29472 := of_decide_eq_true (by kernel_check_true)

private theorem move77243 : moveTest 77243 = true := by kernel_check_true
private theorem target77243 : target (flat 77243) = 29468 := of_decide_eq_true (by kernel_check_true)

private theorem move77244 : moveTest 77244 = true := by kernel_check_true
private theorem target77244 : target (flat 77244) = 29466 := of_decide_eq_true (by kernel_check_true)

private theorem move77245 : moveTest 77245 = true := by kernel_check_true
private theorem target77245 : target (flat 77245) = 29450 := of_decide_eq_true (by kernel_check_true)

private theorem move77246 : moveTest 77246 = true := by kernel_check_true
private theorem target77246 : target (flat 77246) = 29441 := of_decide_eq_true (by kernel_check_true)

private theorem move77247 : moveTest 77247 = true := by kernel_check_true
private theorem target77247 : target (flat 77247) = 29448 := of_decide_eq_true (by kernel_check_true)

private theorem move77248 : moveTest 77248 = true := by kernel_check_true
private theorem target77248 : target (flat 77248) = 29459 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 77241 ≤ a) (hi : a < 77249) :
    CheckedAddress a := by
  have choice : a = 77241 ∨ a = 77242 ∨ a = 77243 ∨ a = 77244 ∨ a = 77245 ∨ a = 77246 ∨ a = 77247 ∨ a = 77248 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target77241]
    exact ⟨move77241, price29427⟩
  · unfold CheckedAddress
    rw [target77242]
    exact ⟨move77242, price29472⟩
  · unfold CheckedAddress
    rw [target77243]
    exact ⟨move77243, price29468⟩
  · unfold CheckedAddress
    rw [target77244]
    exact ⟨move77244, price29466⟩
  · unfold CheckedAddress
    rw [target77245]
    exact ⟨move77245, price29450⟩
  · unfold CheckedAddress
    rw [target77246]
    exact ⟨move77246, price29441⟩
  · unfold CheckedAddress
    rw [target77247]
    exact ⟨move77247, price29448⟩
  · unfold CheckedAddress
    rw [target77248]
    exact ⟨move77248, price29459⟩

end Levine.RankThreeLowCharts.Chart481
