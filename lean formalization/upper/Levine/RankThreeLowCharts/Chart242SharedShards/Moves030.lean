import Levine.RankThreeLowCharts.Chart242SharedShards.Input
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart242
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move49925 : moveTest 49925 = true := by kernel_check_true
private theorem target49925 : target (flat 49925) = 17094 := of_decide_eq_true (by kernel_check_true)

private theorem move49926 : moveTest 49926 = true := by kernel_check_true
private theorem target49926 : target (flat 49926) = 17098 := of_decide_eq_true (by kernel_check_true)

private theorem move49927 : moveTest 49927 = true := by kernel_check_true
private theorem target49927 : target (flat 49927) = 17092 := of_decide_eq_true (by kernel_check_true)

private theorem move49928 : moveTest 49928 = true := by kernel_check_true
private theorem target49928 : target (flat 49928) = 17098 := of_decide_eq_true (by kernel_check_true)

private theorem move49929 : moveTest 49929 = true := by kernel_check_true
private theorem target49929 : target (flat 49929) = 17094 := of_decide_eq_true (by kernel_check_true)

private theorem move49930 : moveTest 49930 = true := by kernel_check_true
private theorem target49930 : target (flat 49930) = 17087 := of_decide_eq_true (by kernel_check_true)

private theorem move49931 : moveTest 49931 = true := by kernel_check_true
private theorem target49931 : target (flat 49931) = 17094 := of_decide_eq_true (by kernel_check_true)

private theorem move49932 : moveTest 49932 = true := by kernel_check_true
private theorem target49932 : target (flat 49932) = 17100 := of_decide_eq_true (by kernel_check_true)

theorem moves30 (a : ℕ) (lo : 49925 ≤ a) (hi : a < 49933) :
    CheckedAddress a := by
  have choice : a = 49925 ∨ a = 49926 ∨ a = 49927 ∨ a = 49928 ∨ a = 49929 ∨ a = 49930 ∨ a = 49931 ∨ a = 49932 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target49925]
    exact ⟨move49925, price17094⟩
  · unfold CheckedAddress
    rw [target49926]
    exact ⟨move49926, price17098⟩
  · unfold CheckedAddress
    rw [target49927]
    exact ⟨move49927, price17092⟩
  · unfold CheckedAddress
    rw [target49928]
    exact ⟨move49928, price17098⟩
  · unfold CheckedAddress
    rw [target49929]
    exact ⟨move49929, price17094⟩
  · unfold CheckedAddress
    rw [target49930]
    exact ⟨move49930, price17087⟩
  · unfold CheckedAddress
    rw [target49931]
    exact ⟨move49931, price17094⟩
  · unfold CheckedAddress
    rw [target49932]
    exact ⟨move49932, price17100⟩

end Levine.RankThreeLowCharts.Chart242
