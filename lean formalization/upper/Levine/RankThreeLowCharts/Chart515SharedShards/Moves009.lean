import Levine.RankThreeLowCharts.Chart515SharedShards.Input
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart515
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80890 : moveTest 80890 = true := by kernel_check_true
private theorem target80890 : target (flat 80890) = 30907 := of_decide_eq_true (by kernel_check_true)

private theorem move80891 : moveTest 80891 = true := by kernel_check_true
private theorem target80891 : target (flat 80891) = 30911 := of_decide_eq_true (by kernel_check_true)

private theorem move80892 : moveTest 80892 = true := by kernel_check_true
private theorem target80892 : target (flat 80892) = 30909 := of_decide_eq_true (by kernel_check_true)

private theorem move80893 : moveTest 80893 = true := by kernel_check_true
private theorem target80893 : target (flat 80893) = 30905 := of_decide_eq_true (by kernel_check_true)

private theorem move80894 : moveTest 80894 = true := by kernel_check_true
private theorem target80894 : target (flat 80894) = 30928 := of_decide_eq_true (by kernel_check_true)

private theorem move80895 : moveTest 80895 = true := by kernel_check_true
private theorem target80895 : target (flat 80895) = 30905 := of_decide_eq_true (by kernel_check_true)

private theorem move80896 : moveTest 80896 = true := by kernel_check_true
private theorem target80896 : target (flat 80896) = 30928 := of_decide_eq_true (by kernel_check_true)

private theorem move80897 : moveTest 80897 = true := by kernel_check_true
private theorem target80897 : target (flat 80897) = 30899 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 80890 ≤ a) (hi : a < 80898) :
    CheckedAddress a := by
  have choice : a = 80890 ∨ a = 80891 ∨ a = 80892 ∨ a = 80893 ∨ a = 80894 ∨ a = 80895 ∨ a = 80896 ∨ a = 80897 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80890]
    exact ⟨move80890, price30907⟩
  · unfold CheckedAddress
    rw [target80891]
    exact ⟨move80891, price30911⟩
  · unfold CheckedAddress
    rw [target80892]
    exact ⟨move80892, price30909⟩
  · unfold CheckedAddress
    rw [target80893]
    exact ⟨move80893, price30905⟩
  · unfold CheckedAddress
    rw [target80894]
    exact ⟨move80894, price30928⟩
  · unfold CheckedAddress
    rw [target80895]
    exact ⟨move80895, price30905⟩
  · unfold CheckedAddress
    rw [target80896]
    exact ⟨move80896, price30928⟩
  · unfold CheckedAddress
    rw [target80897]
    exact ⟨move80897, price30899⟩

end Levine.RankThreeLowCharts.Chart515
