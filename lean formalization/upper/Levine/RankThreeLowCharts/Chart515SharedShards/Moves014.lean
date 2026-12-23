import Levine.RankThreeLowCharts.Chart515SharedShards.Input
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart515
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80930 : moveTest 80930 = true := by kernel_check_true
private theorem target80930 : target (flat 80930) = 30893 := of_decide_eq_true (by kernel_check_true)

private theorem move80931 : moveTest 80931 = true := by kernel_check_true
private theorem target80931 : target (flat 80931) = 30908 := of_decide_eq_true (by kernel_check_true)

private theorem move80932 : moveTest 80932 = true := by kernel_check_true
private theorem target80932 : target (flat 80932) = 30897 := of_decide_eq_true (by kernel_check_true)

private theorem move80933 : moveTest 80933 = true := by kernel_check_true
private theorem target80933 : target (flat 80933) = 30910 := of_decide_eq_true (by kernel_check_true)

private theorem move80934 : moveTest 80934 = true := by kernel_check_true
private theorem target80934 : target (flat 80934) = 30923 := of_decide_eq_true (by kernel_check_true)

private theorem move80935 : moveTest 80935 = true := by kernel_check_true
private theorem target80935 : target (flat 80935) = 30897 := of_decide_eq_true (by kernel_check_true)

private theorem move80936 : moveTest 80936 = true := by kernel_check_true
private theorem target80936 : target (flat 80936) = 30910 := of_decide_eq_true (by kernel_check_true)

private theorem move80937 : moveTest 80937 = true := by kernel_check_true
private theorem target80937 : target (flat 80937) = 30923 := of_decide_eq_true (by kernel_check_true)

theorem moves14 (a : ℕ) (lo : 80930 ≤ a) (hi : a < 80938) :
    CheckedAddress a := by
  have choice : a = 80930 ∨ a = 80931 ∨ a = 80932 ∨ a = 80933 ∨ a = 80934 ∨ a = 80935 ∨ a = 80936 ∨ a = 80937 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80930]
    exact ⟨move80930, price30893⟩
  · unfold CheckedAddress
    rw [target80931]
    exact ⟨move80931, price30908⟩
  · unfold CheckedAddress
    rw [target80932]
    exact ⟨move80932, price30897⟩
  · unfold CheckedAddress
    rw [target80933]
    exact ⟨move80933, price30910⟩
  · unfold CheckedAddress
    rw [target80934]
    exact ⟨move80934, price30923⟩
  · unfold CheckedAddress
    rw [target80935]
    exact ⟨move80935, price30897⟩
  · unfold CheckedAddress
    rw [target80936]
    exact ⟨move80936, price30910⟩
  · unfold CheckedAddress
    rw [target80937]
    exact ⟨move80937, price30923⟩

end Levine.RankThreeLowCharts.Chart515
