import Levine.RankThreeLowCharts.Chart1472SharedShards.Input
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart1472
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move114931 : moveTest 114931 = true := by kernel_check_true
private theorem target114931 : target (flat 114931) = 50187 := of_decide_eq_true (by kernel_check_true)

private theorem move114932 : moveTest 114932 = true := by kernel_check_true
private theorem target114932 : target (flat 114932) = 50165 := of_decide_eq_true (by kernel_check_true)

private theorem move114933 : moveTest 114933 = true := by kernel_check_true
private theorem target114933 : target (flat 114933) = 50172 := of_decide_eq_true (by kernel_check_true)

private theorem move114934 : moveTest 114934 = true := by kernel_check_true
private theorem target114934 : target (flat 114934) = 50187 := of_decide_eq_true (by kernel_check_true)

private theorem move114935 : moveTest 114935 = true := by kernel_check_true
private theorem target114935 : target (flat 114935) = 50159 := of_decide_eq_true (by kernel_check_true)

private theorem move114936 : moveTest 114936 = true := by kernel_check_true
private theorem target114936 : target (flat 114936) = 50157 := of_decide_eq_true (by kernel_check_true)

private theorem move114937 : moveTest 114937 = true := by kernel_check_true
private theorem target114937 : target (flat 114937) = 50207 := of_decide_eq_true (by kernel_check_true)

private theorem move114938 : moveTest 114938 = true := by kernel_check_true
private theorem target114938 : target (flat 114938) = 50206 := of_decide_eq_true (by kernel_check_true)

private theorem move114939 : moveTest 114939 = true := by kernel_check_true
private theorem target114939 : target (flat 114939) = 50163 := of_decide_eq_true (by kernel_check_true)

private theorem move114940 : moveTest 114940 = true := by kernel_check_true
private theorem target114940 : target (flat 114940) = 50161 := of_decide_eq_true (by kernel_check_true)

private theorem move114941 : moveTest 114941 = true := by kernel_check_true
private theorem target114941 : target (flat 114941) = 50199 := of_decide_eq_true (by kernel_check_true)

private theorem move114942 : moveTest 114942 = true := by kernel_check_true
private theorem target114942 : target (flat 114942) = 50202 := of_decide_eq_true (by kernel_check_true)

private theorem move114943 : moveTest 114943 = true := by kernel_check_true
private theorem target114943 : target (flat 114943) = 50149 := of_decide_eq_true (by kernel_check_true)

private theorem move114944 : moveTest 114944 = true := by kernel_check_true
private theorem target114944 : target (flat 114944) = 50151 := of_decide_eq_true (by kernel_check_true)

private theorem move114945 : moveTest 114945 = true := by kernel_check_true
private theorem target114945 : target (flat 114945) = 50147 := of_decide_eq_true (by kernel_check_true)

private theorem move114946 : moveTest 114946 = true := by kernel_check_true
private theorem target114946 : target (flat 114946) = 50201 := of_decide_eq_true (by kernel_check_true)

theorem moves12 (a : ℕ) (lo : 114931 ≤ a) (hi : a < 114947) :
    CheckedAddress a := by
  have choice : a = 114931 ∨ a = 114932 ∨ a = 114933 ∨ a = 114934 ∨ a = 114935 ∨ a = 114936 ∨ a = 114937 ∨ a = 114938 ∨ a = 114939 ∨ a = 114940 ∨ a = 114941 ∨ a = 114942 ∨ a = 114943 ∨ a = 114944 ∨ a = 114945 ∨ a = 114946 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target114931]
    exact ⟨move114931, price50187⟩
  · unfold CheckedAddress
    rw [target114932]
    exact ⟨move114932, price50165⟩
  · unfold CheckedAddress
    rw [target114933]
    exact ⟨move114933, price50172⟩
  · unfold CheckedAddress
    rw [target114934]
    exact ⟨move114934, price50187⟩
  · unfold CheckedAddress
    rw [target114935]
    exact ⟨move114935, price50159⟩
  · unfold CheckedAddress
    rw [target114936]
    exact ⟨move114936, price50157⟩
  · unfold CheckedAddress
    rw [target114937]
    exact ⟨move114937, price50207⟩
  · unfold CheckedAddress
    rw [target114938]
    exact ⟨move114938, price50206⟩
  · unfold CheckedAddress
    rw [target114939]
    exact ⟨move114939, price50163⟩
  · unfold CheckedAddress
    rw [target114940]
    exact ⟨move114940, price50161⟩
  · unfold CheckedAddress
    rw [target114941]
    exact ⟨move114941, price50199⟩
  · unfold CheckedAddress
    rw [target114942]
    exact ⟨move114942, price50202⟩
  · unfold CheckedAddress
    rw [target114943]
    exact ⟨move114943, price50149⟩
  · unfold CheckedAddress
    rw [target114944]
    exact ⟨move114944, price50151⟩
  · unfold CheckedAddress
    rw [target114945]
    exact ⟨move114945, price50147⟩
  · unfold CheckedAddress
    rw [target114946]
    exact ⟨move114946, price50201⟩

end Levine.RankThreeLowCharts.Chart1472
