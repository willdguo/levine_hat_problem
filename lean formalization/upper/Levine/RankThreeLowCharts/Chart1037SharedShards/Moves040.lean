import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106927 : moveTest 106927 = true := by kernel_check_true
private theorem target106927 : target (flat 106927) = 45356 := of_decide_eq_true (by kernel_check_true)

private theorem move106928 : moveTest 106928 = true := by kernel_check_true
private theorem target106928 : target (flat 106928) = 45351 := of_decide_eq_true (by kernel_check_true)

private theorem move106929 : moveTest 106929 = true := by kernel_check_true
private theorem target106929 : target (flat 106929) = 45327 := of_decide_eq_true (by kernel_check_true)

private theorem move106930 : moveTest 106930 = true := by kernel_check_true
private theorem target106930 : target (flat 106930) = 45324 := of_decide_eq_true (by kernel_check_true)

private theorem move106931 : moveTest 106931 = true := by kernel_check_true
private theorem target106931 : target (flat 106931) = 45331 := of_decide_eq_true (by kernel_check_true)

private theorem move106932 : moveTest 106932 = true := by kernel_check_true
private theorem target106932 : target (flat 106932) = 45331 := of_decide_eq_true (by kernel_check_true)

private theorem move106933 : moveTest 106933 = true := by kernel_check_true
private theorem target106933 : target (flat 106933) = 45324 := of_decide_eq_true (by kernel_check_true)

private theorem move106934 : moveTest 106934 = true := by kernel_check_true
private theorem target106934 : target (flat 106934) = 45327 := of_decide_eq_true (by kernel_check_true)

theorem moves40 (a : ℕ) (lo : 106927 ≤ a) (hi : a < 106935) :
    CheckedAddress a := by
  have choice : a = 106927 ∨ a = 106928 ∨ a = 106929 ∨ a = 106930 ∨ a = 106931 ∨ a = 106932 ∨ a = 106933 ∨ a = 106934 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106927]
    exact ⟨move106927, price45356⟩
  · unfold CheckedAddress
    rw [target106928]
    exact ⟨move106928, price45351⟩
  · unfold CheckedAddress
    rw [target106929]
    exact ⟨move106929, price45327⟩
  · unfold CheckedAddress
    rw [target106930]
    exact ⟨move106930, price45324⟩
  · unfold CheckedAddress
    rw [target106931]
    exact ⟨move106931, price45331⟩
  · unfold CheckedAddress
    rw [target106932]
    exact ⟨move106932, price45331⟩
  · unfold CheckedAddress
    rw [target106933]
    exact ⟨move106933, price45324⟩
  · unfold CheckedAddress
    rw [target106934]
    exact ⟨move106934, price45327⟩

end Levine.RankThreeLowCharts.Chart1037
