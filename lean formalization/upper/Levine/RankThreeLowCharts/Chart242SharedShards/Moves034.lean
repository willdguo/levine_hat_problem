import Levine.RankThreeLowCharts.Chart242SharedShards.Input
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart242
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move49957 : moveTest 49957 = true := by kernel_check_true
private theorem target49957 : target (flat 49957) = 17100 := of_decide_eq_true (by kernel_check_true)

private theorem move49958 : moveTest 49958 = true := by kernel_check_true
private theorem target49958 : target (flat 49958) = 17087 := of_decide_eq_true (by kernel_check_true)

private theorem move49959 : moveTest 49959 = true := by kernel_check_true
private theorem target49959 : target (flat 49959) = 17101 := of_decide_eq_true (by kernel_check_true)

private theorem move49960 : moveTest 49960 = true := by kernel_check_true
private theorem target49960 : target (flat 49960) = 17098 := of_decide_eq_true (by kernel_check_true)

private theorem move49961 : moveTest 49961 = true := by kernel_check_true
private theorem target49961 : target (flat 49961) = 17102 := of_decide_eq_true (by kernel_check_true)

private theorem move49962 : moveTest 49962 = true := by kernel_check_true
private theorem target49962 : target (flat 49962) = 17099 := of_decide_eq_true (by kernel_check_true)

private theorem move49963 : moveTest 49963 = true := by kernel_check_true
private theorem target49963 : target (flat 49963) = 17087 := of_decide_eq_true (by kernel_check_true)

private theorem move49964 : moveTest 49964 = true := by kernel_check_true
private theorem target49964 : target (flat 49964) = 17101 := of_decide_eq_true (by kernel_check_true)

theorem moves34 (a : ℕ) (lo : 49957 ≤ a) (hi : a < 49965) :
    CheckedAddress a := by
  have choice : a = 49957 ∨ a = 49958 ∨ a = 49959 ∨ a = 49960 ∨ a = 49961 ∨ a = 49962 ∨ a = 49963 ∨ a = 49964 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target49957]
    exact ⟨move49957, price17100⟩
  · unfold CheckedAddress
    rw [target49958]
    exact ⟨move49958, price17087⟩
  · unfold CheckedAddress
    rw [target49959]
    exact ⟨move49959, price17101⟩
  · unfold CheckedAddress
    rw [target49960]
    exact ⟨move49960, price17098⟩
  · unfold CheckedAddress
    rw [target49961]
    exact ⟨move49961, price17102⟩
  · unfold CheckedAddress
    rw [target49962]
    exact ⟨move49962, price17099⟩
  · unfold CheckedAddress
    rw [target49963]
    exact ⟨move49963, price17087⟩
  · unfold CheckedAddress
    rw [target49964]
    exact ⟨move49964, price17101⟩

end Levine.RankThreeLowCharts.Chart242
