import Levine.RankThreeLowCharts.Chart245SharedShards.Input
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices005

namespace Levine.RankThreeLowCharts.Chart245
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50075 : moveTest 50075 = true := by kernel_check_true
private theorem target50075 : target (flat 50075) = 17104 := of_decide_eq_true (by kernel_check_true)

private theorem move50076 : moveTest 50076 = true := by kernel_check_true
private theorem target50076 : target (flat 50076) = 17110 := of_decide_eq_true (by kernel_check_true)

private theorem move50077 : moveTest 50077 = true := by kernel_check_true
private theorem target50077 : target (flat 50077) = 17109 := of_decide_eq_true (by kernel_check_true)

private theorem move50078 : moveTest 50078 = true := by kernel_check_true
private theorem target50078 : target (flat 50078) = 17106 := of_decide_eq_true (by kernel_check_true)

private theorem move50079 : moveTest 50079 = true := by kernel_check_true
private theorem target50079 : target (flat 50079) = 17114 := of_decide_eq_true (by kernel_check_true)

private theorem move50080 : moveTest 50080 = true := by kernel_check_true
private theorem target50080 : target (flat 50080) = 17105 := of_decide_eq_true (by kernel_check_true)

private theorem move50081 : moveTest 50081 = true := by kernel_check_true
private theorem target50081 : target (flat 50081) = 17113 := of_decide_eq_true (by kernel_check_true)

private theorem move50082 : moveTest 50082 = true := by kernel_check_true
private theorem target50082 : target (flat 50082) = 17110 := of_decide_eq_true (by kernel_check_true)


theorem moves6 (a : ℕ) (lo : 50075 ≤ a) (hi : a < 50083) :
    CheckedAddress a := by
  have choice : a = 50075 ∨ a = 50076 ∨ a = 50077 ∨ a = 50078 ∨ a = 50079 ∨ a = 50080 ∨ a = 50081 ∨ a = 50082 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50075]
    exact ⟨move50075, price17104⟩
  · unfold CheckedAddress
    rw [target50076]
    exact ⟨move50076, price17110⟩
  · unfold CheckedAddress
    rw [target50077]
    exact ⟨move50077, price17109⟩
  · unfold CheckedAddress
    rw [target50078]
    exact ⟨move50078, price17106⟩
  · unfold CheckedAddress
    rw [target50079]
    exact ⟨move50079, price17114⟩
  · unfold CheckedAddress
    rw [target50080]
    exact ⟨move50080, price17105⟩
  · unfold CheckedAddress
    rw [target50081]
    exact ⟨move50081, price17113⟩
  · unfold CheckedAddress
    rw [target50082]
    exact ⟨move50082, price17110⟩

end Levine.RankThreeLowCharts.Chart245
