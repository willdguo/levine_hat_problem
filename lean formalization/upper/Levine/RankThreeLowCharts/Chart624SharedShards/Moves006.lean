import Levine.RankThreeLowCharts.Chart624SharedShards.Input
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart624
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move87073 : moveTest 87073 = true := by kernel_check_true
private theorem target87073 : target (flat 87073) = 35418 := of_decide_eq_true (by kernel_check_true)

private theorem move87074 : moveTest 87074 = true := by kernel_check_true
private theorem target87074 : target (flat 87074) = 35369 := of_decide_eq_true (by kernel_check_true)

private theorem move87075 : moveTest 87075 = true := by kernel_check_true
private theorem target87075 : target (flat 87075) = 35415 := of_decide_eq_true (by kernel_check_true)

private theorem move87076 : moveTest 87076 = true := by kernel_check_true
private theorem target87076 : target (flat 87076) = 35410 := of_decide_eq_true (by kernel_check_true)

private theorem move87077 : moveTest 87077 = true := by kernel_check_true
private theorem target87077 : target (flat 87077) = 35420 := of_decide_eq_true (by kernel_check_true)

private theorem move87078 : moveTest 87078 = true := by kernel_check_true
private theorem target87078 : target (flat 87078) = 35382 := of_decide_eq_true (by kernel_check_true)

private theorem move87079 : moveTest 87079 = true := by kernel_check_true
private theorem target87079 : target (flat 87079) = 35375 := of_decide_eq_true (by kernel_check_true)

private theorem move87080 : moveTest 87080 = true := by kernel_check_true
private theorem target87080 : target (flat 87080) = 35417 := of_decide_eq_true (by kernel_check_true)

private theorem move87081 : moveTest 87081 = true := by kernel_check_true
private theorem target87081 : target (flat 87081) = 35368 := of_decide_eq_true (by kernel_check_true)

private theorem move87082 : moveTest 87082 = true := by kernel_check_true
private theorem target87082 : target (flat 87082) = 35360 := of_decide_eq_true (by kernel_check_true)

private theorem move87083 : moveTest 87083 = true := by kernel_check_true
private theorem target87083 : target (flat 87083) = 35402 := of_decide_eq_true (by kernel_check_true)

private theorem move87084 : moveTest 87084 = true := by kernel_check_true
private theorem target87084 : target (flat 87084) = 35348 := of_decide_eq_true (by kernel_check_true)

private theorem move87085 : moveTest 87085 = true := by kernel_check_true
private theorem target87085 : target (flat 87085) = 35412 := of_decide_eq_true (by kernel_check_true)

private theorem move87086 : moveTest 87086 = true := by kernel_check_true
private theorem target87086 : target (flat 87086) = 35403 := of_decide_eq_true (by kernel_check_true)

private theorem move87087 : moveTest 87087 = true := by kernel_check_true
private theorem target87087 : target (flat 87087) = 35420 := of_decide_eq_true (by kernel_check_true)

private theorem move87088 : moveTest 87088 = true := by kernel_check_true
private theorem target87088 : target (flat 87088) = 35417 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 87073 ≤ a) (hi : a < 87089) :
    CheckedAddress a := by
  have choice : a = 87073 ∨ a = 87074 ∨ a = 87075 ∨ a = 87076 ∨ a = 87077 ∨ a = 87078 ∨ a = 87079 ∨ a = 87080 ∨ a = 87081 ∨ a = 87082 ∨ a = 87083 ∨ a = 87084 ∨ a = 87085 ∨ a = 87086 ∨ a = 87087 ∨ a = 87088 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target87073]
    exact ⟨move87073, price35418⟩
  · unfold CheckedAddress
    rw [target87074]
    exact ⟨move87074, price35369⟩
  · unfold CheckedAddress
    rw [target87075]
    exact ⟨move87075, price35415⟩
  · unfold CheckedAddress
    rw [target87076]
    exact ⟨move87076, price35410⟩
  · unfold CheckedAddress
    rw [target87077]
    exact ⟨move87077, price35420⟩
  · unfold CheckedAddress
    rw [target87078]
    exact ⟨move87078, price35382⟩
  · unfold CheckedAddress
    rw [target87079]
    exact ⟨move87079, price35375⟩
  · unfold CheckedAddress
    rw [target87080]
    exact ⟨move87080, price35417⟩
  · unfold CheckedAddress
    rw [target87081]
    exact ⟨move87081, price35368⟩
  · unfold CheckedAddress
    rw [target87082]
    exact ⟨move87082, price35360⟩
  · unfold CheckedAddress
    rw [target87083]
    exact ⟨move87083, price35402⟩
  · unfold CheckedAddress
    rw [target87084]
    exact ⟨move87084, price35348⟩
  · unfold CheckedAddress
    rw [target87085]
    exact ⟨move87085, price35412⟩
  · unfold CheckedAddress
    rw [target87086]
    exact ⟨move87086, price35403⟩
  · unfold CheckedAddress
    rw [target87087]
    exact ⟨move87087, price35420⟩
  · unfold CheckedAddress
    rw [target87088]
    exact ⟨move87088, price35417⟩

end Levine.RankThreeLowCharts.Chart624
