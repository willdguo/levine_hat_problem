import Levine.RankThreeLowCharts.Chart41SharedShards.Input
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart41SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart41
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move19019 : moveTest 19019 = true := by kernel_check_true
private theorem target19019 : target (flat 19019) = 3256 := of_decide_eq_true (by kernel_check_true)

private theorem move19020 : moveTest 19020 = true := by kernel_check_true
private theorem target19020 : target (flat 19020) = 3263 := of_decide_eq_true (by kernel_check_true)

private theorem move19021 : moveTest 19021 = true := by kernel_check_true
private theorem target19021 : target (flat 19021) = 3263 := of_decide_eq_true (by kernel_check_true)

private theorem move19022 : moveTest 19022 = true := by kernel_check_true
private theorem target19022 : target (flat 19022) = 3263 := of_decide_eq_true (by kernel_check_true)

private theorem move19023 : moveTest 19023 = true := by kernel_check_true
private theorem target19023 : target (flat 19023) = 3272 := of_decide_eq_true (by kernel_check_true)

private theorem move19024 : moveTest 19024 = true := by kernel_check_true
private theorem target19024 : target (flat 19024) = 3262 := of_decide_eq_true (by kernel_check_true)

private theorem move19025 : moveTest 19025 = true := by kernel_check_true
private theorem target19025 : target (flat 19025) = 3270 := of_decide_eq_true (by kernel_check_true)

private theorem move19026 : moveTest 19026 = true := by kernel_check_true
private theorem target19026 : target (flat 19026) = 3266 := of_decide_eq_true (by kernel_check_true)


theorem moves19 (a : ℕ) (lo : 19019 ≤ a) (hi : a < 19027) :
    CheckedAddress a := by
  have choice : a = 19019 ∨ a = 19020 ∨ a = 19021 ∨ a = 19022 ∨ a = 19023 ∨ a = 19024 ∨ a = 19025 ∨ a = 19026 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target19019]
    exact ⟨move19019, price3256⟩
  · unfold CheckedAddress
    rw [target19020]
    exact ⟨move19020, price3263⟩
  · unfold CheckedAddress
    rw [target19021]
    exact ⟨move19021, price3263⟩
  · unfold CheckedAddress
    rw [target19022]
    exact ⟨move19022, price3263⟩
  · unfold CheckedAddress
    rw [target19023]
    exact ⟨move19023, price3272⟩
  · unfold CheckedAddress
    rw [target19024]
    exact ⟨move19024, price3262⟩
  · unfold CheckedAddress
    rw [target19025]
    exact ⟨move19025, price3270⟩
  · unfold CheckedAddress
    rw [target19026]
    exact ⟨move19026, price3266⟩

end Levine.RankThreeLowCharts.Chart41
