import Levine.RankThreeLowCharts.Chart245SharedShards.Input
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart245
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50035 : moveTest 50035 = true := by kernel_check_true
private theorem target50035 : target (flat 50035) = 17118 := of_decide_eq_true (by kernel_check_true)

private theorem move50036 : moveTest 50036 = true := by kernel_check_true
private theorem target50036 : target (flat 50036) = 17117 := of_decide_eq_true (by kernel_check_true)

private theorem move50037 : moveTest 50037 = true := by kernel_check_true
private theorem target50037 : target (flat 50037) = 17118 := of_decide_eq_true (by kernel_check_true)

private theorem move50038 : moveTest 50038 = true := by kernel_check_true
private theorem target50038 : target (flat 50038) = 17117 := of_decide_eq_true (by kernel_check_true)

private theorem move50039 : moveTest 50039 = true := by kernel_check_true
private theorem target50039 : target (flat 50039) = 17118 := of_decide_eq_true (by kernel_check_true)

private theorem move50040 : moveTest 50040 = true := by kernel_check_true
private theorem target50040 : target (flat 50040) = 17118 := of_decide_eq_true (by kernel_check_true)

private theorem move50041 : moveTest 50041 = true := by kernel_check_true
private theorem target50041 : target (flat 50041) = 17111 := of_decide_eq_true (by kernel_check_true)

private theorem move50042 : moveTest 50042 = true := by kernel_check_true
private theorem target50042 : target (flat 50042) = 17116 := of_decide_eq_true (by kernel_check_true)


theorem moves1 (a : ℕ) (lo : 50035 ≤ a) (hi : a < 50043) :
    CheckedAddress a := by
  have choice : a = 50035 ∨ a = 50036 ∨ a = 50037 ∨ a = 50038 ∨ a = 50039 ∨ a = 50040 ∨ a = 50041 ∨ a = 50042 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50035]
    exact ⟨move50035, price17118⟩
  · unfold CheckedAddress
    rw [target50036]
    exact ⟨move50036, price17117⟩
  · unfold CheckedAddress
    rw [target50037]
    exact ⟨move50037, price17118⟩
  · unfold CheckedAddress
    rw [target50038]
    exact ⟨move50038, price17117⟩
  · unfold CheckedAddress
    rw [target50039]
    exact ⟨move50039, price17118⟩
  · unfold CheckedAddress
    rw [target50040]
    exact ⟨move50040, price17118⟩
  · unfold CheckedAddress
    rw [target50041]
    exact ⟨move50041, price17111⟩
  · unfold CheckedAddress
    rw [target50042]
    exact ⟨move50042, price17116⟩

end Levine.RankThreeLowCharts.Chart245
