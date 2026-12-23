import Levine.RankThreeLowCharts.Chart242SharedShards.Input
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart242
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50013 : moveTest 50013 = true := by kernel_check_true
private theorem target50013 : target (flat 50013) = 17100 := of_decide_eq_true (by kernel_check_true)

private theorem move50014 : moveTest 50014 = true := by kernel_check_true
private theorem target50014 : target (flat 50014) = 17101 := of_decide_eq_true (by kernel_check_true)

private theorem move50015 : moveTest 50015 = true := by kernel_check_true
private theorem target50015 : target (flat 50015) = 17098 := of_decide_eq_true (by kernel_check_true)

private theorem move50016 : moveTest 50016 = true := by kernel_check_true
private theorem target50016 : target (flat 50016) = 17102 := of_decide_eq_true (by kernel_check_true)

private theorem move50017 : moveTest 50017 = true := by kernel_check_true
private theorem target50017 : target (flat 50017) = 17099 := of_decide_eq_true (by kernel_check_true)

private theorem move50018 : moveTest 50018 = true := by kernel_check_true
private theorem target50018 : target (flat 50018) = 17098 := of_decide_eq_true (by kernel_check_true)

private theorem move50019 : moveTest 50019 = true := by kernel_check_true
private theorem target50019 : target (flat 50019) = 17102 := of_decide_eq_true (by kernel_check_true)

private theorem move50020 : moveTest 50020 = true := by kernel_check_true
private theorem target50020 : target (flat 50020) = 17099 := of_decide_eq_true (by kernel_check_true)

theorem moves41 (a : ℕ) (lo : 50013 ≤ a) (hi : a < 50021) :
    CheckedAddress a := by
  have choice : a = 50013 ∨ a = 50014 ∨ a = 50015 ∨ a = 50016 ∨ a = 50017 ∨ a = 50018 ∨ a = 50019 ∨ a = 50020 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50013]
    exact ⟨move50013, price17100⟩
  · unfold CheckedAddress
    rw [target50014]
    exact ⟨move50014, price17101⟩
  · unfold CheckedAddress
    rw [target50015]
    exact ⟨move50015, price17098⟩
  · unfold CheckedAddress
    rw [target50016]
    exact ⟨move50016, price17102⟩
  · unfold CheckedAddress
    rw [target50017]
    exact ⟨move50017, price17099⟩
  · unfold CheckedAddress
    rw [target50018]
    exact ⟨move50018, price17098⟩
  · unfold CheckedAddress
    rw [target50019]
    exact ⟨move50019, price17102⟩
  · unfold CheckedAddress
    rw [target50020]
    exact ⟨move50020, price17099⟩

end Levine.RankThreeLowCharts.Chart242
