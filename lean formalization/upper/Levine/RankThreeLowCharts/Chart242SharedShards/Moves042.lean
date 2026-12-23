import Levine.RankThreeLowCharts.Chart242SharedShards.Input
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart242
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50021 : moveTest 50021 = true := by kernel_check_true
private theorem target50021 : target (flat 50021) = 17087 := of_decide_eq_true (by kernel_check_true)

private theorem move50022 : moveTest 50022 = true := by kernel_check_true
private theorem target50022 : target (flat 50022) = 17101 := of_decide_eq_true (by kernel_check_true)

private theorem move50023 : moveTest 50023 = true := by kernel_check_true
private theorem target50023 : target (flat 50023) = 17094 := of_decide_eq_true (by kernel_check_true)

private theorem move50024 : moveTest 50024 = true := by kernel_check_true
private theorem target50024 : target (flat 50024) = 17100 := of_decide_eq_true (by kernel_check_true)

private theorem move50025 : moveTest 50025 = true := by kernel_check_true
private theorem target50025 : target (flat 50025) = 17094 := of_decide_eq_true (by kernel_check_true)

private theorem move50026 : moveTest 50026 = true := by kernel_check_true
private theorem target50026 : target (flat 50026) = 17100 := of_decide_eq_true (by kernel_check_true)

theorem moves42 (a : ℕ) (lo : 50021 ≤ a) (hi : a < 50027) :
    CheckedAddress a := by
  have choice : a = 50021 ∨ a = 50022 ∨ a = 50023 ∨ a = 50024 ∨ a = 50025 ∨ a = 50026 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50021]
    exact ⟨move50021, price17087⟩
  · unfold CheckedAddress
    rw [target50022]
    exact ⟨move50022, price17101⟩
  · unfold CheckedAddress
    rw [target50023]
    exact ⟨move50023, price17094⟩
  · unfold CheckedAddress
    rw [target50024]
    exact ⟨move50024, price17100⟩
  · unfold CheckedAddress
    rw [target50025]
    exact ⟨move50025, price17094⟩
  · unfold CheckedAddress
    rw [target50026]
    exact ⟨move50026, price17100⟩

end Levine.RankThreeLowCharts.Chart242
