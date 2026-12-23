import Levine.RankThreeLowCharts.Chart391SharedShards.Input
import Levine.RankThreeLowCharts.Chart391SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart391SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart391SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart391SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart391SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart391SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart391SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart391SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart391
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move66299 : moveTest 66299 = true := by kernel_check_true
private theorem target66299 : target (flat 66299) = 23310 := of_decide_eq_true (by kernel_check_true)

private theorem move66300 : moveTest 66300 = true := by kernel_check_true
private theorem target66300 : target (flat 66300) = 23285 := of_decide_eq_true (by kernel_check_true)

private theorem move66301 : moveTest 66301 = true := by kernel_check_true
private theorem target66301 : target (flat 66301) = 23279 := of_decide_eq_true (by kernel_check_true)

private theorem move66302 : moveTest 66302 = true := by kernel_check_true
private theorem target66302 : target (flat 66302) = 23289 := of_decide_eq_true (by kernel_check_true)

private theorem move66303 : moveTest 66303 = true := by kernel_check_true
private theorem target66303 : target (flat 66303) = 23265 := of_decide_eq_true (by kernel_check_true)

private theorem move66304 : moveTest 66304 = true := by kernel_check_true
private theorem target66304 : target (flat 66304) = 23314 := of_decide_eq_true (by kernel_check_true)

private theorem move66305 : moveTest 66305 = true := by kernel_check_true
private theorem target66305 : target (flat 66305) = 23309 := of_decide_eq_true (by kernel_check_true)

private theorem move66306 : moveTest 66306 = true := by kernel_check_true
private theorem target66306 : target (flat 66306) = 23312 := of_decide_eq_true (by kernel_check_true)

private theorem move66307 : moveTest 66307 = true := by kernel_check_true
private theorem target66307 : target (flat 66307) = 23303 := of_decide_eq_true (by kernel_check_true)

private theorem move66308 : moveTest 66308 = true := by kernel_check_true
private theorem target66308 : target (flat 66308) = 23273 := of_decide_eq_true (by kernel_check_true)

private theorem move66309 : moveTest 66309 = true := by kernel_check_true
private theorem target66309 : target (flat 66309) = 23267 := of_decide_eq_true (by kernel_check_true)

private theorem move66310 : moveTest 66310 = true := by kernel_check_true
private theorem target66310 : target (flat 66310) = 23277 := of_decide_eq_true (by kernel_check_true)

private theorem move66311 : moveTest 66311 = true := by kernel_check_true
private theorem target66311 : target (flat 66311) = 23263 := of_decide_eq_true (by kernel_check_true)

private theorem move66312 : moveTest 66312 = true := by kernel_check_true
private theorem target66312 : target (flat 66312) = 23307 := of_decide_eq_true (by kernel_check_true)

private theorem move66313 : moveTest 66313 = true := by kernel_check_true
private theorem target66313 : target (flat 66313) = 23302 := of_decide_eq_true (by kernel_check_true)

private theorem move66314 : moveTest 66314 = true := by kernel_check_true
private theorem target66314 : target (flat 66314) = 23305 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 66299 ≤ a) (hi : a < 66315) :
    CheckedAddress a := by
  have choice : a = 66299 ∨ a = 66300 ∨ a = 66301 ∨ a = 66302 ∨ a = 66303 ∨ a = 66304 ∨ a = 66305 ∨ a = 66306 ∨ a = 66307 ∨ a = 66308 ∨ a = 66309 ∨ a = 66310 ∨ a = 66311 ∨ a = 66312 ∨ a = 66313 ∨ a = 66314 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target66299]
    exact ⟨move66299, price23310⟩
  · unfold CheckedAddress
    rw [target66300]
    exact ⟨move66300, price23285⟩
  · unfold CheckedAddress
    rw [target66301]
    exact ⟨move66301, price23279⟩
  · unfold CheckedAddress
    rw [target66302]
    exact ⟨move66302, price23289⟩
  · unfold CheckedAddress
    rw [target66303]
    exact ⟨move66303, price23265⟩
  · unfold CheckedAddress
    rw [target66304]
    exact ⟨move66304, price23314⟩
  · unfold CheckedAddress
    rw [target66305]
    exact ⟨move66305, price23309⟩
  · unfold CheckedAddress
    rw [target66306]
    exact ⟨move66306, price23312⟩
  · unfold CheckedAddress
    rw [target66307]
    exact ⟨move66307, price23303⟩
  · unfold CheckedAddress
    rw [target66308]
    exact ⟨move66308, price23273⟩
  · unfold CheckedAddress
    rw [target66309]
    exact ⟨move66309, price23267⟩
  · unfold CheckedAddress
    rw [target66310]
    exact ⟨move66310, price23277⟩
  · unfold CheckedAddress
    rw [target66311]
    exact ⟨move66311, price23263⟩
  · unfold CheckedAddress
    rw [target66312]
    exact ⟨move66312, price23307⟩
  · unfold CheckedAddress
    rw [target66313]
    exact ⟨move66313, price23302⟩
  · unfold CheckedAddress
    rw [target66314]
    exact ⟨move66314, price23305⟩

end Levine.RankThreeLowCharts.Chart391
