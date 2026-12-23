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

private theorem move49965 : moveTest 49965 = true := by kernel_check_true
private theorem target49965 : target (flat 49965) = 17094 := of_decide_eq_true (by kernel_check_true)

private theorem move49966 : moveTest 49966 = true := by kernel_check_true
private theorem target49966 : target (flat 49966) = 17100 := of_decide_eq_true (by kernel_check_true)

private theorem move49967 : moveTest 49967 = true := by kernel_check_true
private theorem target49967 : target (flat 49967) = 17087 := of_decide_eq_true (by kernel_check_true)

private theorem move49968 : moveTest 49968 = true := by kernel_check_true
private theorem target49968 : target (flat 49968) = 17092 := of_decide_eq_true (by kernel_check_true)

private theorem move49969 : moveTest 49969 = true := by kernel_check_true
private theorem target49969 : target (flat 49969) = 17098 := of_decide_eq_true (by kernel_check_true)

private theorem move49970 : moveTest 49970 = true := by kernel_check_true
private theorem target49970 : target (flat 49970) = 17098 := of_decide_eq_true (by kernel_check_true)

private theorem move49971 : moveTest 49971 = true := by kernel_check_true
private theorem target49971 : target (flat 49971) = 17094 := of_decide_eq_true (by kernel_check_true)

private theorem move49972 : moveTest 49972 = true := by kernel_check_true
private theorem target49972 : target (flat 49972) = 17092 := of_decide_eq_true (by kernel_check_true)

theorem moves35 (a : ℕ) (lo : 49965 ≤ a) (hi : a < 49973) :
    CheckedAddress a := by
  have choice : a = 49965 ∨ a = 49966 ∨ a = 49967 ∨ a = 49968 ∨ a = 49969 ∨ a = 49970 ∨ a = 49971 ∨ a = 49972 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target49965]
    exact ⟨move49965, price17094⟩
  · unfold CheckedAddress
    rw [target49966]
    exact ⟨move49966, price17100⟩
  · unfold CheckedAddress
    rw [target49967]
    exact ⟨move49967, price17087⟩
  · unfold CheckedAddress
    rw [target49968]
    exact ⟨move49968, price17092⟩
  · unfold CheckedAddress
    rw [target49969]
    exact ⟨move49969, price17098⟩
  · unfold CheckedAddress
    rw [target49970]
    exact ⟨move49970, price17098⟩
  · unfold CheckedAddress
    rw [target49971]
    exact ⟨move49971, price17094⟩
  · unfold CheckedAddress
    rw [target49972]
    exact ⟨move49972, price17092⟩

end Levine.RankThreeLowCharts.Chart242
