import Levine.RankThreeLowCharts.Chart842SharedShards.Input
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart842
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move98933 : moveTest 98933 = true := by kernel_check_true
private theorem target98933 : target (flat 98933) = 42236 := of_decide_eq_true (by kernel_check_true)

private theorem move98934 : moveTest 98934 = true := by kernel_check_true
private theorem target98934 : target (flat 98934) = 42230 := of_decide_eq_true (by kernel_check_true)

private theorem move98935 : moveTest 98935 = true := by kernel_check_true
private theorem target98935 : target (flat 98935) = 42215 := of_decide_eq_true (by kernel_check_true)

private theorem move98936 : moveTest 98936 = true := by kernel_check_true
private theorem target98936 : target (flat 98936) = 42235 := of_decide_eq_true (by kernel_check_true)

private theorem move98937 : moveTest 98937 = true := by kernel_check_true
private theorem target98937 : target (flat 98937) = 42243 := of_decide_eq_true (by kernel_check_true)

private theorem move98938 : moveTest 98938 = true := by kernel_check_true
private theorem target98938 : target (flat 98938) = 42219 := of_decide_eq_true (by kernel_check_true)

private theorem move98939 : moveTest 98939 = true := by kernel_check_true
private theorem target98939 : target (flat 98939) = 42242 := of_decide_eq_true (by kernel_check_true)

private theorem move98940 : moveTest 98940 = true := by kernel_check_true
private theorem target98940 : target (flat 98940) = 42227 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 98933 ≤ a) (hi : a < 98941) :
    CheckedAddress a := by
  have choice : a = 98933 ∨ a = 98934 ∨ a = 98935 ∨ a = 98936 ∨ a = 98937 ∨ a = 98938 ∨ a = 98939 ∨ a = 98940 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target98933]
    exact ⟨move98933, price42236⟩
  · unfold CheckedAddress
    rw [target98934]
    exact ⟨move98934, price42230⟩
  · unfold CheckedAddress
    rw [target98935]
    exact ⟨move98935, price42215⟩
  · unfold CheckedAddress
    rw [target98936]
    exact ⟨move98936, price42235⟩
  · unfold CheckedAddress
    rw [target98937]
    exact ⟨move98937, price42243⟩
  · unfold CheckedAddress
    rw [target98938]
    exact ⟨move98938, price42219⟩
  · unfold CheckedAddress
    rw [target98939]
    exact ⟨move98939, price42242⟩
  · unfold CheckedAddress
    rw [target98940]
    exact ⟨move98940, price42227⟩

end Levine.RankThreeLowCharts.Chart842
