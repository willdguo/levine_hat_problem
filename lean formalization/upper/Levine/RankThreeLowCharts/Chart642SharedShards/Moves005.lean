import Levine.RankThreeLowCharts.Chart642SharedShards.Input
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices022
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices023
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices024

namespace Levine.RankThreeLowCharts.Chart642
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move88889 : moveTest 88889 = true := by kernel_check_true
private theorem target88889 : target (flat 88889) = 36275 := of_decide_eq_true (by kernel_check_true)

private theorem move88890 : moveTest 88890 = true := by kernel_check_true
private theorem target88890 : target (flat 88890) = 36279 := of_decide_eq_true (by kernel_check_true)

private theorem move88891 : moveTest 88891 = true := by kernel_check_true
private theorem target88891 : target (flat 88891) = 36258 := of_decide_eq_true (by kernel_check_true)

private theorem move88892 : moveTest 88892 = true := by kernel_check_true
private theorem target88892 : target (flat 88892) = 36257 := of_decide_eq_true (by kernel_check_true)

private theorem move88893 : moveTest 88893 = true := by kernel_check_true
private theorem target88893 : target (flat 88893) = 36279 := of_decide_eq_true (by kernel_check_true)

private theorem move88894 : moveTest 88894 = true := by kernel_check_true
private theorem target88894 : target (flat 88894) = 36276 := of_decide_eq_true (by kernel_check_true)

private theorem move88895 : moveTest 88895 = true := by kernel_check_true
private theorem target88895 : target (flat 88895) = 36275 := of_decide_eq_true (by kernel_check_true)

private theorem move88896 : moveTest 88896 = true := by kernel_check_true
private theorem target88896 : target (flat 88896) = 36244 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 88889 ≤ a) (hi : a < 88897) :
    CheckedAddress a := by
  have choice : a = 88889 ∨ a = 88890 ∨ a = 88891 ∨ a = 88892 ∨ a = 88893 ∨ a = 88894 ∨ a = 88895 ∨ a = 88896 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target88889]
    exact ⟨move88889, price36275⟩
  · unfold CheckedAddress
    rw [target88890]
    exact ⟨move88890, price36279⟩
  · unfold CheckedAddress
    rw [target88891]
    exact ⟨move88891, price36258⟩
  · unfold CheckedAddress
    rw [target88892]
    exact ⟨move88892, price36257⟩
  · unfold CheckedAddress
    rw [target88893]
    exact ⟨move88893, price36279⟩
  · unfold CheckedAddress
    rw [target88894]
    exact ⟨move88894, price36276⟩
  · unfold CheckedAddress
    rw [target88895]
    exact ⟨move88895, price36275⟩
  · unfold CheckedAddress
    rw [target88896]
    exact ⟨move88896, price36244⟩

end Levine.RankThreeLowCharts.Chart642
