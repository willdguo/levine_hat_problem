import Levine.RankThreeLowCharts.Chart1044SharedShards.Input
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices003

namespace Levine.RankThreeLowCharts.Chart1044
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107307 : moveTest 107307 = true := by kernel_check_true
private theorem target107307 : target (flat 107307) = 45381 := of_decide_eq_true (by kernel_check_true)

private theorem move107308 : moveTest 107308 = true := by kernel_check_true
private theorem target107308 : target (flat 107308) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107309 : moveTest 107309 = true := by kernel_check_true
private theorem target107309 : target (flat 107309) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107310 : moveTest 107310 = true := by kernel_check_true
private theorem target107310 : target (flat 107310) = 45381 := of_decide_eq_true (by kernel_check_true)

private theorem move107311 : moveTest 107311 = true := by kernel_check_true
private theorem target107311 : target (flat 107311) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107312 : moveTest 107312 = true := by kernel_check_true
private theorem target107312 : target (flat 107312) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107313 : moveTest 107313 = true := by kernel_check_true
private theorem target107313 : target (flat 107313) = 45382 := of_decide_eq_true (by kernel_check_true)

private theorem move107314 : moveTest 107314 = true := by kernel_check_true
private theorem target107314 : target (flat 107314) = 45386 := of_decide_eq_true (by kernel_check_true)


theorem moves7 (a : ℕ) (lo : 107307 ≤ a) (hi : a < 107315) :
    CheckedAddress a := by
  have choice : a = 107307 ∨ a = 107308 ∨ a = 107309 ∨ a = 107310 ∨ a = 107311 ∨ a = 107312 ∨ a = 107313 ∨ a = 107314 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107307]
    exact ⟨move107307, price45381⟩
  · unfold CheckedAddress
    rw [target107308]
    exact ⟨move107308, price45387⟩
  · unfold CheckedAddress
    rw [target107309]
    exact ⟨move107309, price45387⟩
  · unfold CheckedAddress
    rw [target107310]
    exact ⟨move107310, price45381⟩
  · unfold CheckedAddress
    rw [target107311]
    exact ⟨move107311, price45387⟩
  · unfold CheckedAddress
    rw [target107312]
    exact ⟨move107312, price45387⟩
  · unfold CheckedAddress
    rw [target107313]
    exact ⟨move107313, price45382⟩
  · unfold CheckedAddress
    rw [target107314]
    exact ⟨move107314, price45386⟩

end Levine.RankThreeLowCharts.Chart1044
